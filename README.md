# PixelLock — Image Encryption & Decryption

PixelLock is an academic Flutter mobile application exploring password-protected image encryption and decryption, with local file handling and optional device authentication features.

## What It Does

- Select an image for encryption
- Protect image data using a password-derived key
- Decrypt a previously encrypted file with the correct password
- Save and retrieve files locally
- Track encryption activity without storing passwords or password fingerprints
- Provide optional biometric authentication where supported

## Technology

- Flutter and Dart
- AES-GCM encryption implementation
- PBKDF2-HMAC-SHA-256 key derivation
- Android platform integration
- Local file handling and Flutter secure-storage-related packages

## Repository Layout

- `Source Code/` — Dart application and encryption/decryption implementation
- `Project Files/` — Flutter project configuration
- `Tests/` — test project materials
- `Report + Presentation/` — academic report and presentation

## Run Locally

1. Install the Flutter SDK and Android development toolchain.
2. Clone this repository.
3. Note that this academic repository preserves the original submission layout: the package manifest is under `Project Files/`, while the Dart application files are under `Source Code/`. It is not currently arranged as a directly runnable, conventional Flutter package (`lib/` and platform project directories are not colocated with the manifest).
4. Restore the application files and required Android project structure into a clean Flutter project before running `flutter pub get`, `flutter analyze`, `flutter test`, or `flutter run`. The repository's current `Tests/widget_test.dart` is the untouched Flutter counter starter test, not an application regression suite.

## Security Notice

This repository is an academic project, not a production-certified security product. The published Dart source now uses Dart's secure random source for per-file salts and AES-GCM nonces. The app-lock password now uses salted PBKDF2-HMAC-SHA-256 (600,000 iterations), with successful legacy SHA-256 logins upgraded in place. Encryption passwords are no longer stored in SharedPreferences; older raw password lists and password fingerprints are removed during migration. The previously published APK has not been rebuilt from these changes, and the complete encryption, file-format, key-derivation, and platform-security implementation has not yet received an independent security review. Do not use the existing APK or source as the sole protection for confidential or irreplaceable images.

## Academic Deliverables

- [Project report (DOCX)](Report%20%2B%20Presentation/Hadi%20Mcheimech-42130168-%20CSCI490-REPORT.docx)
- [Project presentation (PPTX)](Report%20%2B%20Presentation/Pixel-Lock-%20Presentation.pptx)

## Author

**Hadi Mcheimech** — [GitHub](https://github.com/HadiMch) · [LinkedIn](https://www.linkedin.com/in/hadi-mcheimech-a23791309)
