import 'package:flutter/material.dart';

import '../data/info.dart';
import '../screens/detail.dart';
import '../theme.dart';

IconData ikonKategori(String kategori) => switch (kategori) {
  'Penyakit' => Icons.medical_services,
  'Gizi' => Icons.restaurant,
  _ => Icons.directions_run,
};

/// Menampilkan foto dari aset atau URL, dengan ikon cadangan.
class Foto extends StatelessWidget {
  const Foto(this.nama, {super.key, this.kategori = '', this.ukuran = 56});

  final String nama;
  final String kategori;
  final double ukuran;

  @override
  Widget build(BuildContext context) {
    Widget cadangan(BuildContext _, Object _, StackTrace? _) => Container(
      width: ukuran,
      height: ukuran,
      color: hijauMuda,
      child: Icon(ikonKategori(kategori), color: hijauUtama),
    );
    final Widget gambar = nama.startsWith('http')
        ? Image.network(
            nama,
            width: ukuran,
            height: ukuran,
            fit: BoxFit.cover,
            errorBuilder: cadangan,
          )
        : Image.asset(
            'assets/images/$nama',
            width: ukuran,
            height: ukuran,
            fit: BoxFit.cover,
            errorBuilder: cadangan,
          );
    return ClipRRect(borderRadius: BorderRadius.circular(12), child: gambar);
  }
}

class KartuInfo extends StatelessWidget {
  const KartuInfo(this.info, {super.key});

  final Info info;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Foto(info.foto, kategori: info.kategori, ukuran: 48),
        title: Text(info.judul, style: judulKartu),
        subtitle: Text(
          info.ringkasan,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: keterangan,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => bukaDetail(context, info),
      ),
    );
  }
}

void bukaDetail(BuildContext context, Info info) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => DetailPage(info)),
  );
}
