# API Pocket: Rencana Sprint dan Daftar Task

Dokumen ini memecah blueprint API Pocket menjadi 8 sprint mingguan. Setiap sprint memiliki tujuan, daftar task yang bisa dicentang, hasil akhir, dan cara verifikasi.

Status workspace saat ini di `/Users/iam24/Developer/Personal/api_pocket`:
- Project Flutter bawaan sudah dibuat dengan Dart SDK ^3.13.7 dan file awal `lib/main.dart`.
- Konfigurasi Android di `android/app/build.gradle.kts` masih memakai applicationId `com.example.api_pocket` serta `minSdk` dan `targetSdk` bawaan Flutter.
- Package tambahan, font, struktur folder Clean Architecture, tema gelap, dan database belum dipasang.

## Ringkasan Jadwal 8 Sprint

| Sprint | Fokus Utama | Prioritas | Hasil Akhir |
| --- | --- | --- | --- |
| Sprint 1 | Fondasi project, tema gelap, navigasi, dan dashboard awal | P0 | Kerangka aplikasi berjalan di Android Emulator |
| Sprint 2 | Request Builder UI dan model domain | P0 | Editor HTTP request lengkap tanpa eksekusi jaringan |
| Sprint 3 | HTTP engine, keamanan credential, dan error handling | P0 | Client HTTP berfungsi untuk semua method dan auth |
| Sprint 4 | Response Viewer dan syntax highlighting JSON | P0 | Tampilan response lengkap dengan pencarian dan salin |
| Sprint 5 | Database Drift, Collections, History, dan Environments | P0 | Workspace offline penuh yang bertahan setelah restart |
| Sprint 6 | Import/Export, batas Free, halaman Pro, dan Settings | P0 dan P1 | MVP lengkap seluruh fitur utama |
| Sprint 7 | Pengujian otomatis, audit keamanan, dan stabilitas | P0 | Release candidate lulus 18 kriteria MVP |
| Sprint 8 | Signing, aset Play Store, Internal dan Closed Testing | P0 | Signed AAB terpasang di jalur closed testing |

## Sprint 1: Fondasi Project dan Kerangka Aplikasi

Tujuan: Menyiapkan struktur Clean Architecture, tema developer gelap, navigasi 4 menu, dan layar awal agar aplikasi siap dikembangkan per fitur.

### Task Konfigurasi dan Setup
- [ ] Ubah `namespace` dan `applicationId` di `android/app/build.gradle.kts` menjadi `com.apipocket.app`.
- [ ] Atur `minSdk = 26` dan `targetSdk = 36` di `android/app/build.gradle.kts`, lalu ubah label aplikasi di `AndroidManifest.xml` menjadi API Pocket.
- [ ] Tambahkan dependency stabil terbaru di `pubspec.yaml`: flutter_riverpod, go_router, dio, drift, sqlite3_flutter_libs, path_provider, path, flutter_secure_storage, json_annotation, intl, uuid, file_picker, dan share_plus.
- [ ] Tambahkan dev dependency di `pubspec.yaml`: build_runner, drift_dev, json_serializable, dan mocktail.
- [ ] Jalankan `flutter pub get` dan simpan perubahan `pubspec.lock`.
- [ ] Unduh font Inter dan JetBrains Mono ke folder `assets/fonts/`, lalu daftarkan pada `pubspec.yaml`.
- [ ] Buat struktur folder `lib/core`, `lib/features`, `lib/shared`, `test/core`, `test/features`, `test/fixtures`, dan `integration_test`.

### Task Design System dan Navigasi
- [ ] Buat palet warna di `lib/core/theme/app_colors.dart`: Background #111318, Surface #1B1F27, Primary #9B8AFB, Success #36C995, Warning #F0B65A, Error #F06C78, Text #DDE2EC, dan Muted #858D9D.
- [ ] Buat tipografi di `lib/core/theme/app_typography.dart` dengan Inter untuk antarmuka dan JetBrains Mono untuk data teknis.
- [ ] Buat tema utama di `lib/core/theme/app_theme.dart` untuk input, tombol, tab, kartu, dan bottom navigation.
- [ ] Pasang `ProviderScope` di `lib/main.dart` dan buat konfigurasi router di `lib/core/router/app_router.dart` memakai GoRouter.
- [ ] Daftarkan shell route untuk 4 menu bawah: Home, Collections, History, dan Settings.
- [ ] Daftarkan route untuk Splash, Onboarding, Request Builder, Response Viewer, Collection Detail, Environments, Import/Export, dan Pro Upgrade.

### Task Layar Awal
- [ ] Bangun layar Splash untuk inisialisasi awal dan pengecekan status onboarding.
- [ ] Bangun layar Onboarding ringkas untuk memperkenalkan fitur utama dengan opsi lewati.
- [ ] Bangun layar Home awal berisi sapaan developer, kartu jumlah saved requests, kartu jumlah requests sent, kartu quick request, dan tombol New Request.

### Kriteria Selesai Sprint 1
- Aplikasi berjalan mulus di Android Emulator.
- Perpindahan 4 menu bottom navigation berfungsi normal.
- `flutter analyze` selesai tanpa error.

## Sprint 2: Request Builder UI dan Validasi

Tujuan: Membangun layar inti pembuat HTTP request beserta state management dan validasi input.

### Task Domain dan State
- [ ] Buat entitas domain untuk `ApiRequest`, pasangan key-value berstatus aktif atau nonaktif, konfigurasi auth, dan enum method GET, POST, PUT, PATCH, DELETE.
- [ ] Buat validator di `lib/core/utils/validators.dart` untuk memeriksa format URL, skema HTTP atau HTTPS, nama header, dan keabsahan sintaks JSON.
- [ ] Buat Riverpod controller dan state untuk Request Builder di `lib/features/request_builder/presentation/controllers/`.

### Task Antarmuka Request Builder
- [ ] Bangun bar utama berisi pemilih HTTP method berwarna kontras, input URL monospace, dan tombol Send yang mudah dijangkau ibu jari.
- [ ] Bangun tab Params dengan daftar key-value yang mendukung tambah, ubah, hapus, dan toggle aktif/nonaktif serta sinkron dengan query string URL.
- [ ] Bangun tab Headers dengan daftar key-value dan tombol preset cepat untuk `Content-Type: application/json` dan `Accept: application/json`.
- [ ] Bangun tab Body dengan editor teks JetBrains Mono, tombol format JSON, dan indikator error jika format JSON belum valid.
- [ ] Bangun tab Auth dengan pilihan None, Bearer Token, dan Basic Auth lengkap dengan tombol sembunyikan atau tampilkan token dan password.
- [ ] Bangun tombol dan dialog Save Request untuk mengisi nama request serta memilih atau membuat collection tujuan.

### Task Pengujian Sprint 2
- [ ] Tulis unit test untuk validator URL, sinkronisasi query params, dan validator JSON.
- [ ] Tulis widget test untuk perpindahan tab Params, Headers, Body, dan Auth serta input dasar.

### Kriteria Selesai Sprint 2
- Pengguna bisa menyusun request GET, POST, PUT, PATCH, dan DELETE lengkap di UI.
- Semua unit test dan widget test Sprint 2 lulus.

## Sprint 3: HTTP Engine dan Lapisan Keamanan

Tujuan: Mengirim HTTP request nyata ke endpoint eksternal dengan penanganan error, pembatalan, batas ukuran response, dan perlindungan credential.

### Task Keamanan Credential dan Redaction
- [ ] Buat wrapper secure storage di `lib/core/security/secure_storage.dart` berbasis `flutter_secure_storage` untuk menyimpan Bearer token, username/password Basic Auth, dan variable rahasia di Android Keystore.
- [ ] Buat utilitas masker di `lib/core/security/sensitive_data_masker.dart` untuk menyamarkan header `Authorization`, cookie, dan kunci sensitif sebelum ditampilkan di log atau history.

### Task Klien HTTP Dio
- [ ] Buat `DioClient` di `lib/core/network/dio_client.dart` dengan pengaturan timeout default 30 detik dan `validateStatus` yang menerima semua kode status HTTP 100 sampai 599 sebagai response valid.
- [ ] Terapkan batas ukuran response maksimum agar response berukuran sangat besar tidak memicu crash memori.
- [ ] Buat `RequestInterceptor` di `lib/core/network/request_interceptor.dart` yang tidak pernah mencatat token atau credential ke log.
- [ ] Terapkan penanganan redirect aman agar header `Authorization` tidak diteruskan otomatis saat redirect berpindah origin atau domain.
- [ ] Pastikan verifikasi sertifikat TLS tetap aktif secara default dan sediakan opsi izin koneksi HTTP lokal dengan peringatan risiko saat mengirim credential tanpa TLS.
- [ ] Buat pemetaan error di `lib/core/network/network_exceptions.dart` untuk DNS failure, connection timeout, receive timeout, SSL error, request dibatalkan, dan koneksi offline.

### Task Alur Eksekusi Request
- [ ] Buat `SendRequestUseCase` yang memvalidasi request, menyuntikkan variable environment aktif, memuat credential dari secure storage, mengirim request lewat Dio, serta menghitung durasi milidetik dan ukuran byte response.
- [ ] Hubungkan tombol Send pada Request Builder ke `SendRequestUseCase` lengkap dengan status loading dan tombol Cancel memakai `CancelToken`.

### Task Pengujian Sprint 3
- [ ] Tulis unit test memakai `mocktail` untuk skenario HTTP 200, 400, 401, 404, 500, DNS failure, timeout, SSL error, redirect lintas domain, batas ukuran response, dan masking header `Authorization`.

### Kriteria Selesai Sprint 3
- Request GET, POST, PUT, PATCH, dan DELETE berhasil dikirim ke endpoint uji seperti `jsonplaceholder.typicode.com`.
- Response 4xx dan 5xx tetap tampil sebagai hasil HTTP valid, bukan crash atau error transport.
- Tidak ada token atau password yang muncul di console log.

## Sprint 4: Response Viewer

Tujuan: Menyajikan hasil HTTP response secara cepat, rapi, dan mudah dibaca di layar smartphone.

### Task Pemrosesan dan Highlighting
- [ ] Buat utilitas di `lib/core/utils/json_formatter.dart` untuk merapikan JSON valid dan beralih mulus ke teks mentah saat response berupa JSON tidak valid, kosong, atau data biner.
- [ ] Buat widget syntax highlighter JSON kustom dengan font JetBrains Mono dan warna terpisah untuk key, string, angka, boolean, serta null.

### Task Antarmuka Response Viewer
- [ ] Bangun ringkasan metrik di bagian atas: badge status code berwarna sesuai kelompok status, durasi dalam ms, dan ukuran response dalam B, KB, atau MB.
- [ ] Bangun tab Pretty JSON, Raw, dan Headers.
- [ ] Tambahkan kolom pencarian teks di dalam hasil JSON dengan penanda kecocokan.
- [ ] Tambahkan tombol salin response body dan salin headers lengkap dengan konfirmasi snackbar.
- [ ] Bangun tampilan state error jaringan yang jelas untuk timeout, DNS error, SSL error, dan peringatan saat response dipotong karena melebihi batas ukuran.

### Task Pengujian Sprint 4
- [ ] Tulis unit test untuk `json_formatter.dart` mencakup JSON bersarang, JSON rusak, body kosong, dan konten biner.
- [ ] Tulis widget test untuk tampilan status 200, 401, 500, mode Raw, mode Headers, dan fitur pencarian.

### Kriteria Selesai Sprint 4
- Pengguna bisa mengirim request dan langsung membaca response JSON ber-highlight, raw response, serta headers tanpa lag.

## Sprint 5: Database Drift, Collections, History, dan Environments

Tujuan: Mengubah aplikasi menjadi workspace offline-first yang menyimpan semua data lokal dengan aman.

### Task Setup Database Drift dan Keamanan Backup
- [ ] Definisikan 7 tabel di `lib/core/database/tables/`: `collections`, `api_requests`, `request_headers`, `request_params`, `environments`, `environment_variables`, dan `request_history`.
- [ ] Bangun `AppDatabase` di `lib/core/database/app_database.dart` beserta strategi migrasi awal dan jalankan `dart run build_runner build --delete-conflicting-outputs`.
- [ ] Atur pengecualian backup Android di `AndroidManifest.xml` dan file aturan ekstraksi data agar database sensitif dan credential tidak ikut dicadangkan ke cloud tanpa enkripsi.

### Task Fitur Collections
- [ ] Buat repository dan controller Collections untuk membuat, mengedit nama dan deskripsi, serta menghapus collection dengan dialog konfirmasi.
- [ ] Bangun layar Collections dan layar Collection Detail untuk melihat daftar request tersimpan, membuka request ke Request Builder, menduplikasi, atau menghapus request.
- [ ] Sambungkan tombol Save pada Request Builder untuk menyimpan atau memperbarui request beserta headers, params, dan `credential_ref`.

### Task Fitur Request History
- [ ] Simpan snapshot setiap eksekusi request ke `request_history` dengan header sensitif yang sudah dimasking agar history tetap akurat meski request asli diubah.
- [ ] Bangun layar History yang menampilkan riwayat terbaru, mendukung pencarian sederhana, dan bisa diketuk untuk memuat ulang request ke Request Builder.
- [ ] Terapkan pemangkasan otomatis sesuai batas retensi Free yaitu 50 record terakhir.

### Task Fitur Environments
- [ ] Bangun layar Environments untuk membuat, mengedit, menghapus, dan mengaktifkan satu environment.
- [ ] Bangun editor variable key-value dengan opsi `is_secret`; simpan nilai variable rahasia di secure storage dan hanya simpan referensinya di SQLite.
- [ ] Hubungkan resolver variable `{{nama_variable}}` ke `SendRequestUseCase` untuk URL, headers, params, dan body.

### Task Integrasi Dashboard Home
- [ ] Sambungkan angka saved requests, total requests sent, dan kartu quick request di layar Home ke stream data Drift secara langsung.

### Kriteria Selesai Sprint 5
- Semua collection, request, environment, dan history tetap utuh setelah aplikasi ditutup penuh dan dibuka kembali.
- Pemeriksaan langsung pada file database SQLite memastikan tidak ada token atau password dalam bentuk plaintext.

## Sprint 6: Import/Export, Batas Free, Pro Screen, dan Settings

Tujuan: Melengkapi fitur MVP tingkat P1, aturan batas paket Free, halaman pengaturan, serta pemolesan antarmuka.

### Task Import dan Export
- [ ] Rancang format JSON ekspor collection yang menyertakan struktur request, headers, params, dan tipe auth tanpa mengekspor nilai rahasia token atau password.
- [ ] Bangun layar Import/Export dengan ekspor file memakai `share_plus` dan impor file memakai `file_picker`.
- [ ] Terapkan validasi ketat saat impor: batasi ukuran file maksimum, verifikasi struktur JSON, dan tolak payload rusak dengan pesan yang jelas.

### Task Paket Free dan Halaman Pro
- [ ] Buat layanan kebijakan kuota terpusat untuk batas Free: maksimal 3 collections, 2 environments, dan 50 request history.
- [ ] Tampilkan pesan yang jelas beserta tautan ke halaman Pro saat pengguna mencapai batas Free.
- [ ] Bangun layar Pro Upgrade yang menampilkan perbandingan Free dan Pro secara jujur. Jangan menampilkan tombol beli palsu; sambungkan ke produk uji Google Play Billing hanya jika sudah siap diuji, atau tampilkan status segera hadir sampai integrasi billing stabil.

### Task Layar Settings dan Pemolesan UI
- [ ] Bangun layar Settings: atur timeout default, sakelar izin jaringan lokal HTTP, hapus seluruh history, hapus seluruh data lokal dengan konfirmasi ganda, tautan kebijakan privasi, dan versi aplikasi.
- [ ] Rapikan empty state, loading state, perilaku keyboard di editor, dan responsivitas layout di berbagai ukuran layar Android.

### Kriteria Selesai Sprint 6
- Seluruh fitur P0 dan P1 berjalan stabil dari ujung ke ujung.
- Pengguna bisa mengekspor collection lalu mengimpornya kembali tanpa kehilangan data non-rahasia.

## Sprint 7: QA, Pengujian Otomatis, dan Audit Keamanan

Tujuan: Memastikan aplikasi bebas crash blocker, bebas kebocoran data sensitif, dan memenuhi seluruh 18 kriteria MVP.

### Task Pengujian Otomatis
- [ ] Lengkapi unit test untuk JSON formatter, validator URL, environment resolver, masker data sensitif, aturan kuota Free, dan pemetaan error jaringan.
- [ ] Lengkapi widget test untuk semua layar P0 utama.
- [ ] Tulis integration test di `integration_test/` untuk alur lengkap: kirim request GET/POST/PUT/PATCH/DELETE, simpan ke collection, buka history, ganti environment, dan import/export.

### Task Pengujian Kasus Ekstrem dan Keamanan
- [ ] Uji manual dan otomatis pada kondisi DNS error, connection timeout, JSON tidak valid, response kosong, response biner, redirect lintas domain, HTTP 401 dan 500, serta response berukuran sangat besar.
- [ ] Audit log aplikasi dan database lokal untuk memastikan nol kebocoran token, password, atau API key.
- [ ] Jika memasang Firebase Crashlytics, pastikan tidak ada URL, header, atau body request yang ikut terkirim dalam laporan crash.
- [ ] Uji aplikasi di beberapa perangkat atau emulator Android dengan ukuran layar berbeda serta versi Android 8.0 ke atas.

### Checklist 18 Kriteria Kesiapan MVP
- [ ] GET request berhasil.
- [ ] POST JSON body berhasil.
- [ ] PUT, PATCH, dan DELETE berhasil.
- [ ] Query parameters berfungsi.
- [ ] Custom headers berfungsi.
- [ ] Bearer Token dan Basic Auth berfungsi.
- [ ] Response 2xx, 4xx, dan 5xx ditampilkan dengan benar.
- [ ] Network error dan timeout ditangani dengan baik.
- [ ] Response JSON dan raw dapat dibaca.
- [ ] Response duration dan size tampil akurat.
- [ ] Collection dapat dibuat, diedit, dan dihapus.
- [ ] History tersimpan setelah aplikasi ditutup.
- [ ] Environment variables berfungsi.
- [ ] Credential tidak muncul di log atau history.
- [ ] Import dan export berjalan normal.
- [ ] Tidak crash saat menerima response besar.
- [ ] Tidak ada data sensitif di crash reporting.
- [ ] Semua alur utama lulus integration testing.

### Kriteria Selesai Sprint 7
- `flutter test` dan `integration_test` lulus 100 persen.
- Semua 18 poin checklist MVP tercentang.

## Sprint 8: Rilis Google Play Store dan Closed Testing

Tujuan: Menyiapkan paket rilis bertanda tangan digital, melengkapi kepatuhan Play Store, dan menjalankan closed testing.

### Task Aset dan Kepatuhan Play Store
- [ ] Buat adaptive app icon, feature graphic, dan screenshot aplikasi asli untuk halaman Play Store.
- [ ] Tulis dan publikasikan dokumen Privacy Policy yang menjelaskan sifat offline-first dan pemrosesan data lokal.
- [ ] Siapkan isian formulir Data Safety Google Play sesuai perilaku aplikasi yang sebenarnya.

### Task Signing dan Build Release
- [ ] Buat upload keystore Android dan simpan file keystore beserta kredensial di tempat aman di luar repositori.
- [ ] Konfigurasi release signing di `android/app/build.gradle.kts` memakai `key.properties`, lalu pastikan `key.properties` dan file `.jks` masuk ke `.gitignore`.
- [ ] Jalankan pemeriksaan akhir: `flutter doctor -v`, `flutter analyze`, `flutter test`, lalu bangun AAB lewat `flutter build appbundle --release`.
- [ ] Verifikasi file hasil build di `build/app/outputs/bundle/release/app-release.aab`.

### Task Peluncuran Pengujian
- [ ] Unggah signed AAB ke jalur Internal Testing di Google Play Console dan uji pemasangan bersama 3 sampai 5 tester internal.
- [ ] Buka jalur Closed Testing dengan minimal 12 tester aktif yang tetap bergabung selama 14 hari berturut-turut.
- [ ] Beri panduan skenario uji nyata ke tester, catat masukan dan bug, perbaiki temuan prioritas, lalu siapkan pengajuan akses produksi.

### Kriteria Selesai Sprint 8
- Signed AAB berhasil dipasang dari Google Play Internal Testing tanpa crash blocker.
- Jalur Closed Testing aktif berjalan menuju syarat akses produksi.
