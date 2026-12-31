
# 🏥 Sehat Yuks

**Sehat Yuks** adalah aplikasi edukasi kesehatan berbasis Flutter yang dikembangkan sebagai Tugas Proyek Akhir Kelompok Kesehatan IF-B.

Aplikasi ini bertujuan memberikan informasi dan edukasi kesehatan melalui fitur informasi penyakit, artikel kesehatan, pencarian, serta pengelolaan data.

---

## 📋 Fitur Aplikasi

- 🏠 Splash Screen dan Beranda
- 🩺 Informasi Penyakit
- 📚 Artikel Kesehatan
- 📖 Detail Informasi
- 🔍 Pencarian
- ℹ️ Tentang Aplikasi
- 📊 Pengelolaan Data:
  - Menampilkan data dalam bentuk tabel
  - First / Previous / Next / Last
  - Refresh data
  - Tambah data
  - Edit data
  - Hapus data
  - Pencarian data
- 💾 Penyimpanan data permanen menggunakan SharedPreferences dengan format JSON.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Keterangan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| SharedPreferences | Penyimpanan data lokal |
| Google Chrome | Menjalankan aplikasi versi Web |
| Android SDK | Menjalankan aplikasi versi Android |

## 📌 Persyaratan Instalasi

Sebelum menjalankan aplikasi, pastikan perangkat sudah memiliki:

- Flutter SDK versi **3.35 atau lebih baru**
- Git
- Google Chrome (untuk versi Web)
- Android Studio dan Android SDK (untuk versi Android)

## 🚀 Cara Menjalankan Aplikasi

Ikuti langkah-langkah berikut untuk mengunduh dan menjalankan project Sehat Yuks.

### 1. Clone Repository

Buka terminal atau CMD, kemudian jalankan perintah berikut:

```bash
git clone https://github.com/USERNAME/sehat_yuks.git
```

> Ganti `USERNAME` dengan username GitHub pemilik repository.

### 2. Masuk ke Folder Project

```bash
cd sehat_yuks
```

### 3. Membuat Konfigurasi Platform Android dan Web

Jika folder `android/` dan `web/` belum tersedia, jalankan:

```bash
flutter create --platforms=android,web --project-name sehat_yuks .
```

Perintah ini cukup dijalankan satu kali untuk membuat konfigurasi platform yang diperlukan.

Jika folder platform sudah tersedia dan lengkap di repository, langkah ini dapat dilewati.

### 4. Install Dependencies

Jalankan perintah berikut untuk mengunduh seluruh package yang dibutuhkan:

```bash
flutter pub get
```

### 5. Menjalankan Aplikasi

**A. Menjalankan versi Web melalui Google Chrome**

```bash
flutter run -d chrome
```

Untuk menggunakan port tetap agar penyimpanan browser tetap konsisten:

```bash
flutter run -d chrome --web-port 5000
```

**B. Menjalankan versi Android**

Pastikan emulator Android atau perangkat Android sudah terhubung, kemudian jalankan:

```bash
flutter run
```

### 6. Menjalankan Pengujian Otomatis

Untuk menjalankan pengujian aplikasi, gunakan perintah:

```bash
flutter test
```

---

## 💾 Penyimpanan Data

Aplikasi menggunakan package **SharedPreferences** untuk menyimpan data secara permanen dalam format JSON.

Pada versi Web, data disimpan di browser masing-masing pengguna dan terpisah berdasarkan alamat serta port aplikasi.

Untuk menjaga konsistensi penyimpanan data ketika aplikasi dijalankan kembali, disarankan menggunakan port yang sama, yaitu:

```bash
flutter run -d chrome --web-port 5000
```

## 📁 Struktur Folder Project

```text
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
```

## 👥 Informasi Project

| Keterangan | Detail |
|---|---|
| Nama Aplikasi | Sehat Yuks |
| Jenis Project | Aplikasi Edukasi Kesehatan |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Kelompok | Kesehatan IF-B |
| Kegiatan | Tugas Proyek Akhir |

---

## 📌 Catatan

- Pastikan Flutter sudah terinstal dengan benar sebelum menjalankan project.
- Pastikan koneksi internet tersedia ketika mengunduh dependencies.
- Untuk menjalankan versi Android, diperlukan Android SDK dan emulator atau perangkat Android.
- Jangan menghapus file `pubspec.yaml` karena berisi konfigurasi dependencies project.

---

<p align="center">
  <strong>🏥 SEHAT YUKS</strong>
  <br>
  <em>Belajar Sehat, Hidup Lebih Baik!</em>
  <br><br>
  Dikembangkan untuk Tugas Proyek Akhir Kelompok Kesehatan IF-B.
</p>
