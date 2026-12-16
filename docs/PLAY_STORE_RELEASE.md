# Google Play Store Release & Closed Testing Guide

## 1. Release Configuration Summary
- Application ID: `com.apipocket.app`
- App Name: `API Pocket`
- Version: `1.0.0+1`
- Minimum SDK: API 26 (Android 8.0)
- Target SDK: API 36 (Android 16)
- Release Artifact: `build/app/outputs/bundle/release/app-release.aab`

## 2. Generate Upload Keystore (Run Locally Outside Repo)
Run the following command once and store the `.jks` file and passwords in a secure password manager outside this repository:

```bash
keytool -genkey -v \
  -keystore ~/api-pocket-upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

Then copy `android/key.properties.example` to `android/key.properties` and fill in your real values. Both `android/key.properties` and `*.jks` are ignored by `.gitignore`.

## 3. Final Pre-Release Build Commands
```bash
flutter doctor -v
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release
```

Verify the generated bundle at:
`build/app/outputs/bundle/release/app-release.aab`

## 4. Google Play Data Safety Form Reference
For MVP v1.0 (offline-first, no Firebase Crashlytics or analytics SDK installed):
- Does your app collect or share any of the required user data types? **No**
- All user data stays on-device in local SQLite and Android Keystore.
- Privacy Policy URL: Host `docs/PRIVACY_POLICY.md` on GitHub Pages or your domain and paste the public HTTPS URL into Play Console.

## 5. Store Listing Draft
- **Short description (max 80 chars)**:
  `Your API testing workspace, anywhere. Fast offline-first REST client for Android.`
- **Category**: Developer Tools / Productivity
- **Required visual assets**:
  - Adaptive app icon (512x512 PNG for Play Console)
  - Feature graphic (1024x500 PNG)
  - At least 4 phone screenshots captured from real Android builds: Home Dashboard, Request Builder, Response Viewer (Pretty JSON), Collections & Environments.

## 6. Internal & Closed Testing Plan
1. **Internal Testing (3 to 5 testers)**: Upload signed AAB, verify installation from Play Store, confirm offline persistence across restarts, and check zero crashes.
2. **Closed Testing (minimum 12 active testers for 14 consecutive days)**:
   Ask testers to complete these real workflows:
   - Send GET, POST (JSON body), PUT, PATCH, and DELETE requests.
   - Test Bearer Token and Basic Auth with show/hide toggle.
   - Verify 200, 401, 404, 500, and timeout responses in Pretty JSON, Raw, and Headers tabs.
   - Create up to 3 collections, save requests, restart the app, and confirm data persists.
   - Create an environment with a secret variable (`{{base_url}}`, `{{token}}`) and run a request using it.
   - Export collections to JSON and re-import them.
   - Collect feedback, fix blocker bugs, and submit production access review after day 14.
