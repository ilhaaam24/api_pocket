# Privacy Policy for API Pocket

Effective Date: December 16, 2026  
Application ID: com.apipocket.app

## 1. Overview
API Pocket is an offline-first REST API client for Android. The application does not require user accounts and does not operate a mandatory backend server.

## 2. Data Stored on Your Device
All workspace data you create in API Pocket is stored locally on your device:
- Collections, saved HTTP requests, headers, query parameters, non-secret environment variables, and request history snapshots are stored in a local SQLite database.
- Sensitive credentials (Bearer tokens, Basic Auth usernames and passwords, and secret environment variables) are stored in encrypted device storage via Android Keystore and are referenced by opaque IDs in the local database.
- Authorization headers, cookies, and API keys are masked before saving request history snapshots.
- Local databases and secure storage files are excluded from unencrypted Android cloud backup.

## 3. Network Requests
When you tap Send Request, API Pocket sends HTTP or HTTPS requests directly from your device to the target URL you entered. API Pocket does not proxy, inspect, or transmit your requests to any API Pocket server.

## 4. Import and Export
When you export collections, API Pocket creates a JSON file containing your collection and request structure. Bearer tokens, Basic Auth passwords, and sensitive headers are excluded from exported files.

## 5. Data Collection and Third-Party Sharing
API Pocket v1.0 does not collect personal information, does not include third-party advertising SDKs, and does not sell or share user data with third parties.

## 6. Data Deletion
You can clear request history or erase all local data, including encrypted credentials, at any time from Settings > Delete All Local Data, or by uninstalling the application.

## 7. Contact
If you have questions about this Privacy Policy, please contact the developer via the support email listed on the Google Play Store page.
