import 'package:flutter/material.dart';

import '../theme.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  static const anggota = [
    ('M Dzikri A M', '5520124043'),
    ('M Robby Al Munawirudin', '5520124045'),
    ('M Rizkya Nasti', '5520124054'),
    ('Fachri Adji AR', '5520123012'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: CircleAvatar(
            radius: 48,
            backgroundColor: hijauUtama,
            child: Image.asset('assets/images/logo.png', width: 64),
          ),
        ),
        const SizedBox(height: 12),
        const Center(child: Text('Sehat Yuks', style: judulBagian)),
        const Center(child: Text('Versi 1.0', style: keterangan)),
        const SizedBox(height: 16),
        const Text(
          'Aplikasi edukasi dan informasi kesehatan yang singkat, mudah '
          'dicari, dan mudah dipahami oleh masyarakat.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const Text('Kelompok Kesehatan IF-B', style: judulBagian),
        for (final (nama, npm) in anggota)
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.person, color: hijauUtama),
              title: Text(nama, style: judulKartu),
              subtitle: Text(npm, style: keterangan),
            ),
          ),
      ],
    );
  }
}
