# PixelLock test materials

The repository preserves the original academic submission layout. The Dart source is stored in
`Source Code/`, the Flutter package manifest is stored in `Project Files/`, and the test
placeholder is stored in this directory.

`widget_test.dart` is the default Flutter counter-template smoke test. It is not a PixelLock
feature test and must not be counted as application security or encryption coverage.

The repository is not currently arranged as a directly runnable Flutter package. Before running
Flutter tests, restore the source and platform files into a conventional Flutter project layout,
then add application-specific tests for at least:

- Secure random salt and AES-GCM nonce generation.
- Successful encryption/decryption round trips.
- Wrong-password and tampered-ciphertext rejection.
- Truncated and malformed encrypted-file rejection.
- Salted PBKDF2 app-lock password creation, verification, and legacy SHA-256 migration.
- Legacy history migration and absence of stored passwords or password fingerprints.
- File-write failure and cancellation behavior.

Do not treat a successful starter-widget test as verification of the encryption implementation.
