import 'package:flutter/material.dart';

import '../data/info.dart';
import '../data/store.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'search.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key, required this.keArtikel});

  final VoidCallback keArtikel;

  /// Buka detail bila datanya ada, jika tidak buka pencarian.
  void _buka(BuildContext context, String kata) {
    final hasil = store.items.where((e) => e.judul == kata);
    if (hasil.isEmpty) {
      bukaPencarian(context, kata: kata);
    } else {
      bukaDetail(context, hasil.first);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final List<Info> pilihan = store.items.take(3).toList();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Halo, Sobat Sehat', style: judulBagian),
            const SizedBox(height: 4),
            const Text('Mau belajar apa hari ini?', style: keterangan),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => bukaPencarian(context),
              icon: const Icon(Icons.search),
              label: const Text('Cari penyakit atau artikel'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _menu(
                  'Diabetes',
                  Icons.water_drop,
                  () => _buka(context, 'Diabetes'),
                ),
                _menu(
                  'Hipertensi',
                  Icons.favorite,
                  () => _buka(context, 'Hipertensi'),
                ),
              ],
            ),
            Row(
              children: [
                _menu(
                  'Gizi',
                  Icons.restaurant,
                  () => _buka(context, 'Mengenal Makanan Bergizi'),
                ),
                _menu('Tips Sehat', Icons.directions_run, keArtikel),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Artikel pilihan', style: judulBagian),
            const SizedBox(height: 8),
            ...pilihan.map(KartuInfo.new),
          ],
        );
      },
    );
  }

  Widget _menu(String label, IconData ikon, VoidCallback onTap) {
    return Expanded(
      child: Card(
        color: hijauMuda,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(ikon, color: hijauUtama, size: 32),
                const SizedBox(height: 8),
                Text(label, style: judulKartu),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
