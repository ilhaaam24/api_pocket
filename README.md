# API Pocket

**Your API testing workspace, anywhere.**

API Pocket is a lightweight, offline-first REST API client for Android built with Flutter, Riverpod, GoRouter, Dio, Drift (SQLite), and Android Keystore secure storage.

## Key Features (MVP v1.0)
- **Request Builder**: GET, POST, PUT, PATCH, DELETE, synchronized query params, custom headers with presets, JSON body editor with formatter, and Bearer/Basic authentication.
- **Response Viewer**: Color-coded status, latency, size, custom JSON syntax highlighting, live JSON search, raw view, headers view, and copy actions.
- **Offline Workspace**: Local SQLite persistence via Drift for Collections, Request History snapshots (with masked headers), and Environments with secret variables.
- **Security-First**: Tokens and passwords stay in Android Keystore (`flutter_secure_storage`), Authorization headers are stripped on cross-origin redirects, and unencrypted cloud backups are disabled.
- **Import / Export**: Portable JSON collection backups that automatically exclude secret credentials.

## Development Commands
```bash
flutter pub get
dart run build_runner build --build-filter="lib/core/database/app_database.g.dart"
flutter analyze
flutter test
flutter build appbundle --release
```

## Documentation
- [Privacy Policy](docs/PRIVACY_POLICY.md)
- [Google Play Release & Closed Testing Guide](docs/PLAY_STORE_RELEASE.md)
- [Changelog](CHANGELOG.md)
