Sehat Yuks 🏥

Aplikasi edukasi kesehatan berbasis Flutter yang dikembangkan sebagai Tugas Proyek Akhir Kelompok Kesehatan IF-B.

📋 Fitur
Splash Screen
Beranda
Informasi Penyakit
Artikel Kesehatan
Detail Informasi
Pencarian
Tentang Aplikasi
Pengelolaan Data:
Menampilkan data dalam bentuk tabel
First / Previous / Next / Last
Refresh data
Tambah data
Edit data
Hapus data
Pencarian data
Penyimpanan data permanen menggunakan SharedPreferences dengan format JSON.
🛠️ Teknologi
Flutter 3.35 atau lebih baru
Dart
SharedPreferences
📌 Persyaratan

Sebelum menjalankan aplikasi, pastikan sudah menginstal:

Flutter SDK versi 3.35 atau lebih baru
Git
Google Chrome (untuk menjalankan versi web)
Android Studio dan Android SDK (untuk menjalankan versi Android)
🚀 Cara Menjalankan Aplikasi
1. Clone Repository

Buka terminal atau CMD, kemudian jalankan:

bash
git clone https://github.com/USERNAME/sehat_yuks.git

2. Masuk ke Folder Project
bash
cd sehat_yuks

3. Membuat Konfigurasi Platform

Jalankan perintah berikut jika folder android/ dan web/ belum tersedia:

bash
flutter create --platforms=android,web --project-name sehat_yuks .


Perintah ini cukup dijalankan satu kali jika konfigurasi platform belum tersedia.

4. Install Dependencies
bash
flutter pub get

5. Menjalankan Aplikasi

Versi Web (Google Chrome):

bash
flutter run -d chrome


Versi Android:

bash
flutter run


Pastikan emulator Android atau perangkat Android sudah terhubung.

6. Menjalankan Pengujian
bash
flutter test

💾 Penyimpanan Data

Aplikasi menggunakan SharedPreferences untuk menyimpan data secara permanen dalam format JSON.

Pada versi web, data tersimpan di browser masing-masing pengguna dan terpisah berdasarkan alamat serta port aplikasi.

Untuk mempertahankan data ketika aplikasi dijalankan kembali, gunakan port tetap:

bash
flutter run -d chrome --web-port 5000

📁 Struktur Folder
text
sehat_yuks/
├── assets/
│   ├── images/
│   └── fonts/
├── lib/
│   ├── main.dart
│   ├── theme.dart
│   ├── data/
│   ├── screens/
│   └── widgets/
├── test/
├── android/
├── web/
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md

👥 Informasi Project
Keterangan	Detail
Nama Aplikasi	Sehat Yuks
Jenis Aplikasi	Edukasi Kesehatan
Framework	Flutter
Kelompok	Kesehatan IF-B
Kegiatan	Tugas Proyek Akhir

Sehat Yuks – Belajar Sehat, Hidup Lebih Baik! 🏥

© 2026 Sehat Yuks
