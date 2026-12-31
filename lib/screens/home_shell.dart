import 'package:flutter/material.dart';

import 'beranda.dart';
import 'daftar.dart';
import 'data_page.dart';
import 'search.dart';
import 'tentang.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _pindah(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Image.asset('assets/images/logo.png'),
        ),
        title: const Text('Sehat Yuks'),
        actions: [
          IconButton(
            tooltip: 'Cari',
            icon: const Icon(Icons.search),
            onPressed: () => bukaPencarian(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _index,
        children: [
          BerandaPage(keArtikel: () => _pindah(2)),
          const PenyakitPage(),
          const ArtikelPage(),
          const DataPage(),
          const TentangPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _pindah,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(
            icon: Icon(Icons.medical_services),
            label: 'Penyakit',
          ),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Artikel'),
          NavigationDestination(icon: Icon(Icons.edit_note), label: 'Data'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Tentang'),
        ],
      ),
    );
  }
}
