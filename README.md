# Sehat Yuks

Aplikasi edukasi kesehatan, Tugas Proyek Akhir Kelompok Kesehatan IF-B.

## Cara menjalankan
Butuh Flutter 3.35 atau lebih baru (cek: `flutter --version`).

Di dalam folder ini jalankan berurutan:

    flutter create --platforms=android,web --project-name sehat_yuks .
    flutter pub get
    flutter run -d chrome        (atau: flutter run, untuk HP Android)

Perintah pertama hanya perlu sekali, untuk membuat folder android/ dan web/.
Uji otomatis: `flutter test`.

## Fitur
- Splash, Beranda, Penyakit, Artikel, Detail, Pencarian, Tentang
- Data: form dan tabel, First/Prev/Next/Last, Refresh, Tambah, Edit, Hapus, Cari
- Data tersimpan permanen dengan SharedPreferences (format JSON)

## Package
- shared_preferences: penyimpanan data permanen

## Aset
- assets/images: logo dan ilustrasi buatan sendiri
- assets/fonts: Poppins dan Inter (SIL Open Font License)

## Struktur
    lib/main.dart       titik masuk
    lib/theme.dart      warna dan gaya teks
    lib/data/           model, data awal, penyimpanan
    lib/screens/        halaman
    lib/widgets/        komponen bersama

Di web, data tersimpan per browser dan per alamat. Agar data tetap ada saat
dijalankan ulang, pakai port tetap: `flutter run -d chrome --web-port 5000`.
