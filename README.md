[![PixelLock Flutter CI](https://github.com/HadiMch/Image-En-Decryption-Mobile-App/actions/workflows/flutter.yml/badge.svg?branch=main)](https://github.com/HadiMch/Image-En-Decryption-Mobile-App/actions/workflows/flutter.yml)

# PixelLock — Image Encryption & Decryption

PixelLock is an academic Flutter Android application for password-protected image encryption and
decryption, local file handling, and optional biometric app access.

## Features

- Select an image and encrypt it into the app's `.enc` file format
- AES-GCM authenticated encryption with a password-derived key
- Decrypt encrypted images using the correct password
- Local encryption history without retaining encryption passwords
- Optional biometric authentication for the app lock

## Technology

- Flutter and Dart
- AES-GCM
- PBKDF2-HMAC-SHA-256
- Android platform integration
- Flutter Secure Storage and SharedPreferences

## Repository Layout

- `lib/` — Flutter application source
- `test/` — active Flutter unit tests
- `android-template/` — PixelLock Android manifest and FragmentActivity template
- `Report + Presentation/` — academic report and presentation
- `Tests/README.md` — test coverage notes

## Run Locally

1. Install the Flutter SDK (Dart SDK 3.7.2 or newer) and Java 17.
2. Clone this repository and open its root directory.
3. Generate the Android platform scaffolding:
   ```bash
   flutter create --platforms=android --project-name stega_cryption .
   ```
4. Apply the PixelLock Android templates. In PowerShell:
   ```powershell
   Copy-Item .\android-template\AndroidManifest.xml .\android\app\src\main\AndroidManifest.xml
   New-Item -ItemType Directory -Force .\android\app\src\main\kotlin\com\example\stega_cryption | Out-Null
   Copy-Item .\android-template\MainActivity.kt .\android\app\src\main\kotlin\com\example\stega_cryption\MainActivity.kt
   ```
5. Run:
   ```bash
   flutter pub get
   flutter analyze --no-fatal-infos
   flutter test
   flutter run
   ```

GitHub Actions runs the same setup, analyzes the Dart source, executes the app-lock password
verifier tests, builds a debug APK, and uploads that APK as a workflow artifact. The debug APK is
for testing only and is not a signed production release.

## Security Notice

This is an academic project, not a production-certified security product. The source uses
cryptographically secure random bytes for per-file salts and AES-GCM nonces. The app-lock password
uses salted PBKDF2-HMAC-SHA-256 with 600,000 iterations; successful legacy SHA-256 app-lock
logins are upgraded in place. Encryption passwords are no longer persisted in SharedPreferences,
and legacy raw password lists and password fingerprints are removed during migration.

The existing encrypted-file format uses PBKDF2-HMAC-SHA-256 with 100,000 iterations for image
keys. That legacy format does not record the iteration count, so changing it requires a versioned
file-format migration to preserve compatibility with existing encrypted files. The current
automated tests cover the app-lock password verifier, not the complete encryption/decryption
pipeline. An independent security review has not been completed. Do not rely on this academic
project as the sole protection for confidential or irreplaceable files.

## Academic Deliverables

- [Project report (DOCX)](Report%20%2B%20Presentation/Hadi%20Mcheimech-42130168-%20CSCI490-REPORT.docx)
- [Project presentation (PPTX)](Report%20%2B%20Presentation/Pixel-Lock-%20Presentation.pptx)

## Author

**Hadi Mcheimech** — [GitHub](https://github.com/HadiMch) · [LinkedIn](https://www.linkedin.com/in/hadi-mcheimech-a23791309)
