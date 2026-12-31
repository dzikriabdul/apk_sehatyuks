import 'info.dart';

/// Data awal saat aplikasi pertama kali dijalankan.
const dataAwal = <Info>[
  Info(
    kode: 'KSH-01',
    judul: 'Diabetes',
    kategori: 'Penyakit',
    ringkasan: 'Kadar gula darah tinggi karena gangguan insulin.',
    faktorRisiko:
        'Riwayat keluarga, berat badan berlebih, kurang aktivitas '
        'fisik, dan pola makan tinggi gula.',
    gejala:
        'Sering haus, sering buang air kecil, mudah lelah, dan luka '
        'lama sembuh.',
    pencegahan:
        'Batasi gula, aktif bergerak, jaga berat badan, dan periksa '
        'gula darah secara berkala.',
    foto: 'diabetes.png',
  ),
  Info(
    kode: 'KSH-02',
    judul: 'Hipertensi',
    kategori: 'Penyakit',
    ringkasan: 'Tekanan darah tinggi melebihi batas normal.',
    faktorRisiko:
        'Usia, riwayat keluarga, konsumsi garam berlebih, merokok, '
        'kurang gerak, dan berat badan berlebih.',
    gejala:
        'Sering tidak bergejala. Tekanan darah perlu diukur untuk '
        'mengetahuinya.',
    pencegahan: 'Kurangi garam, kelola stres, olahraga rutin.',
    foto: 'hipertensi.png',
  ),
  Info(
    kode: 'KSH-03',
    judul: 'Mengenal Makanan Bergizi',
    kategori: 'Gizi',
    ringkasan: 'Isi piringku seimbang: makanan pokok, lauk, sayur, dan buah.',
    pencegahan: 'Minum air putih cukup.',
    foto: 'gizi.png',
  ),
  Info(
    kode: 'KSH-04',
    judul: 'Rutin Berolahraga',
    kategori: 'Tips Sehat',
    ringkasan: 'Aktivitas fisik minimal 30 menit setiap hari.',
    pencegahan: 'Menjaga kebugaran jasmani.',
    foto: 'olahraga.png',
  ),
  Info(
    kode: 'KSH-05',
    judul: 'Tidur yang Cukup',
    kategori: 'Tips Sehat',
    ringkasan: 'Orang dewasa umumnya membutuhkan tidur 7 sampai 9 jam.',
    pencegahan: 'Tidur dan bangun pada jam yang teratur.',
    foto: 'tidur.png',
  ),
];
