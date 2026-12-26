import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stega_cryption/password_verifier.dart';

void main() {
  group('PasswordVerifier', () {
    test('creates salted PBKDF2 verifiers and checks passwords', () {
      const password = 'PixelLock-Test-Password-2026!';
      final encoded = PasswordVerifier.hash(password);

      expect(encoded, startsWith('pbkdf2-sha256\$600000\$'));
      expect(PasswordVerifier.isCurrent(encoded), isTrue);
      expect(PasswordVerifier.verify(password, encoded), isTrue);
      expect(PasswordVerifier.verify('incorrect-password', encoded), isFalse);
    });

    test('accepts legacy SHA-256 values for one-time migration', () {
      const password = 'Legacy-Password-2026!';
      final legacy = sha256.convert(utf8.encode(password)).toString();

      expect(PasswordVerifier.isCurrent(legacy), isFalse);
      expect(PasswordVerifier.verify(password, legacy), isTrue);
      expect(PasswordVerifier.verify('wrong-password', legacy), isFalse);
    });

    test('rejects malformed versioned verifiers', () {
      expect(
        PasswordVerifier.verify('password', 'pbkdf2-sha256\$0\$bad\$bad'),
        isFalse,
      );
    });
  });
}
