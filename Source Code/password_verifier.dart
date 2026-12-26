import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:pointycastle/export.dart' as pc;

/// Versioned PBKDF2-HMAC-SHA-256 password verifier.
///
/// Legacy SHA-256 values are accepted for one successful login so they can be
/// upgraded in place. New verifiers use a random per-password salt.
class PasswordVerifier {
  static const String scheme = 'pbkdf2-sha256';
  static const int iterations = 600000;
  static const int saltLength = 16;
  static const int keyLength = 32;

  static String hash(String password) {
    final random = math.Random.secure();
    final salt = Uint8List.fromList(
      List<int>.generate(saltLength, (_) => random.nextInt(256)),
    );
    final key = _derive(password, salt, iterations);
    return '$scheme\$$iterations\$'
        '${base64UrlEncode(salt)}\$'
        '${base64UrlEncode(key)}';
  }

  static bool verify(String password, String encoded) {
    if (!encoded.startsWith('$scheme\$')) {
      // Backward compatibility for the old unsalted SHA-256 app-lock value.
      return _constantTimeEquals(
        utf8.encode(sha256.convert(utf8.encode(password)).toString()),
        utf8.encode(encoded),
      );
    }

    final parts = encoded.split(r'$');
    if (parts.length != 4 || parts[0] != scheme) return false;

    final rounds = int.tryParse(parts[1]);
    if (rounds == null || rounds < 100000 || rounds > 2000000) return false;

    try {
      final salt = base64Url.decode(parts[2]);
      final expected = base64Url.decode(parts[3]);
      if (salt.length != saltLength || expected.length != keyLength) return false;
      final actual = _derive(password, salt, rounds);
      return _constantTimeEquals(actual, expected);
    } on FormatException {
      return false;
    }
  }

  static bool isCurrent(String encoded) => encoded.startsWith('$scheme\$');

  static Uint8List _derive(String password, Uint8List salt, int rounds) {
    final derivator = pc.PBKDF2KeyDerivator(
      pc.HMac(pc.SHA256Digest(), 64),
    )..init(pc.Pbkdf2Parameters(salt, rounds, keyLength));
    return derivator.process(Uint8List.fromList(utf8.encode(password)));
  }

  static bool _constantTimeEquals(List<int> left, List<int> right) {
    if (left.length != right.length) return false;
    var difference = 0;
    for (var i = 0; i < left.length; i++) {
      difference |= left[i] ^ right[i];
    }
    return difference == 0;
  }
}

String hashPasswordInBackground(String password) =>
    PasswordVerifier.hash(password);

bool verifyPasswordInBackground(Map<String, String> values) =>
    PasswordVerifier.verify(values['password']!, values['encoded']!);
