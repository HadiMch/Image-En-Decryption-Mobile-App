# PixelLock test coverage

The active Flutter tests are in the root `test/` directory.

Current automated coverage:
- Basic Flutter widget-test harness smoke check (not full application UI coverage).
- App-lock PBKDF2-HMAC-SHA-256 verifier creation and successful verification.
- Incorrect-password rejection.
- Backward compatibility with legacy unsalted SHA-256 app-lock values.
- Rejection of malformed versioned verifier strings.

The image encryption/decryption pipeline still needs dedicated automated tests for secure salt
and nonce generation, AES-GCM round trips, wrong-password and tamper rejection, malformed-file
handling, history migration, and file-write failure/cancellation. The CI debug APK build does not
replace those missing security tests.
