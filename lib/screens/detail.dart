import 'package:flutter/material.dart';

import '../data/info.dart';
import '../theme.dart';
import '../widgets/common.dart';

class DetailPage extends StatelessWidget {
  const DetailPage(this.info, {super.key});

  final Info info;

  @override
  Widget build(BuildContext context) {
    final penyakit = info.kategori == 'Penyakit';
    return Scaffold(
      appBar: AppBar(title: Text(penyakit ? info.judul : 'Artikel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: Foto(info.foto, kategori: info.kategori, ukuran: 180)),
          const SizedBox(height: 16),
          Text(info.judul, style: judulBagian),
          Text(info.kategori, style: keterangan),
          ..._bagian(penyakit ? 'Pengertian' : 'Ringkasan', info.ringkasan),
          ..._bagian('Faktor risiko', info.faktorRisiko),
          ..._bagian('Gejala umum', info.gejala),
          ..._bagian(penyakit ? 'Pencegahan' : 'Tips sehat', info.pencegahan),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(12),
            color: hijauMuda,
            child: const Text(
              'Informasi ini bukan diagnosis. Konsultasikan keluhan kepada '
              'tenaga kesehatan.',
              style: keterangan,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _bagian(String judul, String isi) {
    if (isi.isEmpty) return const [];
    return [
      const SizedBox(height: 16),
      Text(judul, style: judulKartu),
      const SizedBox(height: 4),
      Text(isi, style: const TextStyle(fontSize: 14, height: 1.5)),
    ];
  }
}
