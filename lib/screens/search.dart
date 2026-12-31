import 'package:flutter/material.dart';

import '../data/store.dart';
import '../widgets/common.dart';

void bukaPencarian(BuildContext context, {String kata = ''}) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => SearchPage(kataAwal: kata)),
  );
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, this.kataAwal = ''});

  final String kataAwal;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late String _kata = widget.kataAwal;

  @override
  Widget build(BuildContext context) {
    final hasil = store.items.where((e) => e.cocok(_kata)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Pencarian')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            initialValue: _kata,
            autofocus: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Ketik kata kunci',
            ),
            onChanged: (v) => setState(() => _kata = v),
          ),
          const SizedBox(height: 8),
          if (hasil.isEmpty) const Text('Tidak ada hasil.'),
          ...hasil.map(KartuInfo.new),
        ],
      ),
    );
  }
}
