# Privacy Policy for API Pocket

Effective Date: December 23, 2026  
Application ID: com.apipocket.app  
Hosted URL: https://ilhaaam24.github.io/api_pocket/privacy-policy.html

## 1. Overview
API Pocket is a completely free, offline-first REST API client for Android. The application does not require user accounts, does not display advertisements, and does not operate a backend server.

## 2. Data Stored Locally on Your Device
All workspace data you create in API Pocket remains strictly on your device:
- Collections, saved HTTP requests, headers, query parameters, non-secret environment variables, and request history snapshots are stored in a local SQLite database.
- Sensitive credentials (Bearer tokens, Basic Auth usernames and passwords, and secret environment variables) are stored in encrypted device storage via Android Keystore and are referenced only by opaque IDs in the local database.
- Sensitive headers such as Authorization, Cookie, and API keys are masked before saving request history snapshots.
- Local databases and secure storage files are excluded from unencrypted Android cloud backup.

## 3. Direct Network Requests
When you send a request, API Pocket sends HTTP or HTTPS requests directly from your device to the target URL you entered. API Pocket does not proxy, inspect, or transmit your requests to any developer-owned server.

## 4. Import and Export
When you export collections, API Pocket creates a JSON file containing your collection and request structure. Bearer tokens, Basic Auth passwords, and sensitive headers are excluded from exported files.

## 5. Data Collection and Third-Party Sharing
API Pocket does not collect personal information, does not include third-party advertising or analytics SDKs, and does not sell or share user data with third parties.

## 6. Data Deletion
You can clear request history or erase all local data, including encrypted credentials, at any time from Settings > Delete All Local Data, or by uninstalling the application.

## 7. Contact
For privacy questions or support, open an issue at https://github.com/ilhaaam24/api_pocket/issues or contact the developer via the support email listed on the Google Play Store page.
