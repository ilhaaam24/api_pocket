# Google Play Store Submission Kit — API Pocket

## 1. App Identity & Technical Config
- **App Name**: API Pocket
- **Application ID**: `com.apipocket.app`
- **Version**: `1.0.0+1`
- **Minimum SDK**: API 26 (Android 8.0)
- **Target SDK**: API 36 (Android 16)
- **Pricing**: Free (No ads, no in-app purchases)
- **Hosted Privacy Policy URL**: `https://ilhaaam24.github.io/api_pocket/privacy-policy.html`
- **Website / Support URL**: `https://ilhaaam24.github.io/api_pocket/`

## 2. Enable GitHub Pages (One-Time Setup)
1. Push the `docs/` folder and `.github/workflows/pages.yml` to `main` on `https://github.com/ilhaaam24/api_pocket`.
2. In GitHub: open **Settings > Pages > Build and deployment > Source** and choose **GitHub Actions** (or **Deploy from a branch** → `main` → `/docs`).
3. Wait 1–2 minutes and verify `https://ilhaaam24.github.io/api_pocket/privacy-policy.html` loads over HTTPS with HTTP 200.

## 3. Store Listing Copy (Ready to Paste)

### Short Description (79 / 80 characters)
`Fast, free, offline-first REST API client for Android. Test endpoints anywhere.`

### Full Description (English)
```
API Pocket is a lightweight, completely free, offline-first REST API client built for developers, QA engineers, and students who need to test and debug endpoints straight from Android.

No account required. No ads. No cloud server storing your tokens.

KEY FEATURES
• Full REST Request Builder: Send GET, POST, PUT, PATCH, and DELETE requests with synchronized query parameters, custom headers, quick JSON presets, and a formatted JSON body editor.
• Authentication & Local Security: Supports Bearer Token and Basic Auth. Credentials and secret environment variables stay encrypted on your device in Android Keystore, and Authorization headers are automatically masked in history and stripped on cross-origin redirects.
• Clear Response Viewer: Inspect color-coded HTTP status codes (2xx, 3xx, 4xx, 5xx), latency in milliseconds, payload size, syntax-highlighted Pretty JSON with live search, Raw response, and Response Headers.
• Unlimited Offline Workspace: Organize requests into local Collections, switch between Environments with {{variable}} substitution, and revisit request snapshots in History.
• Portable JSON Backup: Export and import collections cleanly—secret tokens, passwords, and sensitive headers are excluded automatically.
• Clean Light & Dark Themes: Designed for fast mobile readability in any lighting condition.
```

### Deskripsi Singkat (Bahasa Indonesia, 76 / 80 karakter)
`REST API client Android gratis dan offline-first. Uji endpoint dari mana saja.`

## 4. Google Play Console Declarations

| Section | Exact Answer |
| --- | --- |
| **App access** | All functionality is available without special access (no login needed) |
| **Ads** | No, my app does not contain ads |
| **Content rating (IARC)** | Utility / Productivity / Developer Tool — All Ages |
| **Target audience** | 13+ / 18+ (Not designed for children) |
| **News app** | No |
| **COVID-19 / Health / Financial / Government** | No |
| **Data Safety: Collect or share user data?** | **No** (100% offline-first; zero analytics, ads, or backend servers) |
| **Category & Tags** | Tools (or Productivity) · Developer tools, Utilities |

## 5. Required Visual Assets Checklist
- [x] **App Icon (512x512 PNG)**: `assets/images/play_store_icon_512.png`
- [x] **Feature Graphic (1024x500 PNG)**: `assets/images/play_store_feature_graphic_1024x500.png`
- [ ] **Phone Screenshots (minimum 2, recommended 4–6 PNG/JPEG)**: Capture real screenshots on Android Emulator or phone:
  1. Home Dashboard (Light & Dark)
  2. Request Builder (Method, URL, Params/Headers/JSON Body)
  3. Response Viewer (Pretty JSON syntax highlighting + status/latency/size)
  4. Collections & Environments

## 6. Generate Upload Keystore & Build Signed AAB
Run once outside the repository (keep the `.jks` file and passwords in a password manager):

```bash
keytool -genkey -v \
  -keystore ~/api-pocket-upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

Copy `android/key.properties.example` to `android/key.properties` and fill in your real keystore path and passwords, then build:

```bash
flutter pub get
flutter analyze
flutter test
flutter build appbundle --release
```

Upload `build/app/outputs/bundle/release/app-release.aab` to Play Console.

## 7. Testing Track Rollout
1. **Internal Testing**: Invite 3–5 testers, install from Play Store link, verify offline persistence and zero crashes.
2. **Closed Testing (Personal Play Console accounts created after Nov 13, 2023)**: Keep at least **12 testers opted in continuously for 14 consecutive days**, collect feedback on real API workflows, fix blocker bugs, then apply for Production access.
