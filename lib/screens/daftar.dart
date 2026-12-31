import 'package:flutter/material.dart';

import '../data/store.dart';
import '../theme.dart';
import '../widgets/common.dart';

class PenyakitPage extends StatelessWidget {
  const PenyakitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Informasi Penyakit', style: judulBagian),
          const SizedBox(height: 8),
          ...store.kategori('Penyakit').map(KartuInfo.new),
        ],
      ),
    );
  }
}

class ArtikelPage extends StatefulWidget {
  const ArtikelPage({super.key});

  @override
  State<ArtikelPage> createState() => _ArtikelPageState();
}

class _ArtikelPageState extends State<ArtikelPage> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final data = store.items
            .where((e) => e.kategori != 'Penyakit')
            .where((e) => _filter == 'Semua' || e.kategori == _filter)
            .toList();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Artikel Kesehatan', style: judulBagian),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final f in ['Semua', 'Gizi', 'Tips Sehat'])
                  ChoiceChip(
                    label: Text(f),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (data.isEmpty) const Text('Belum ada artikel.'),
            ...data.map(KartuInfo.new),
          ],
        );
      },
    );
  }
}
