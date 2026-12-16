# Changelog

## 1.0.0+1 - 2026-12-16
### Added
- Dark developer dashboard theme using Inter and JetBrains Mono typography.
- Splash, Onboarding, and 4-tab bottom navigation shell (Home, Collections, History, Settings).
- Request Builder supporting GET, POST, PUT, PATCH, DELETE, bidirectional URL and Params sync, Headers with quick presets, JSON Body editor with validation and formatting, and None/Bearer/Basic Auth.
- Secure Dio HTTP engine with 100-599 status acceptance, cross-origin redirect Authorization stripping, 5 MB response cap, binary detection, timeout and CancelToken support, and local HTTP cleartext credential warning.
- Response Viewer with status/duration/size metrics, Pretty JSON with custom syntax highlighting and live search, Raw view, Headers view, clipboard copy actions, and tailored network error views.
- Offline-first Drift SQLite database (7 tables) with Android Keystore secure storage for tokens and secret environment variables, masked request history snapshots (50-record Free retention), and Android cloud backup exclusion rules.
- Portable JSON Import/Export excluding secrets with strict 2 MB size and schema validation.
- Free tier quota policy (3 collections, 2 environments, 50 history), honest Pro Upgrade comparison screen, and Settings screen with timeout control, local HTTP toggle, and double-confirmed data wipe.
- Unit, widget, real-HTTP E2E, and integration test suites (47 automated tests).
