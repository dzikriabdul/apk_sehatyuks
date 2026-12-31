/// Model satu data kesehatan.
class Info {
  const Info({
    required this.kode,
    required this.judul,
    required this.kategori,
    required this.ringkasan,
    required this.pencegahan,
    this.faktorRisiko = '',
    this.gejala = '',
    this.foto = '',
  });

  static const kategoriList = ['Penyakit', 'Gizi', 'Tips Sehat'];

  final String kode;
  final String judul;
  final String kategori;
  final String ringkasan;
  final String pencegahan;
  final String faktorRisiko;
  final String gejala;
  final String foto;

  bool cocok(String kata) {
    final k = kata.trim().toLowerCase();
    return '$kode $judul $kategori $ringkasan'.toLowerCase().contains(k);
  }

  Map<String, dynamic> toJson() => {
    'kode': kode,
    'judul': judul,
    'kategori': kategori,
    'ringkasan': ringkasan,
    'pencegahan': pencegahan,
    'faktorRisiko': faktorRisiko,
    'gejala': gejala,
    'foto': foto,
  };

  factory Info.fromJson(Map<String, dynamic> j) => Info(
    kode: j['kode'] as String? ?? '',
    judul: j['judul'] as String? ?? '',
    kategori: j['kategori'] as String? ?? kategoriList.first,
    ringkasan: j['ringkasan'] as String? ?? '',
    pencegahan: j['pencegahan'] as String? ?? '',
    faktorRisiko: j['faktorRisiko'] as String? ?? '',
    gejala: j['gejala'] as String? ?? '',
    foto: j['foto'] as String? ?? '',
  );
}
