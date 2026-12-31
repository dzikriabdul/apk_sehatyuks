import 'package:flutter/material.dart';

import '../data/info.dart';
import '../data/store.dart';
import '../theme.dart';
import '../widgets/common.dart';

enum Mode { lihat, tambah, ubah }

/// Tab Data (form) dan List Data (tabel) sesuai rancangan kelompok.
class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tab = TabController(length: 2, vsync: this);
  final _form = GlobalKey<FormState>();
  final _kode = TextEditingController();
  final _judul = TextEditingController();
  final _ringkasan = TextEditingController();
  final _faktor = TextEditingController();
  final _gejala = TextEditingController();
  final _pencegahan = TextEditingController();
  final _foto = TextEditingController();
  String _kategori = Info.kategoriList.first;
  Mode _mode = Mode.lihat;
  int _posisi = 0;

  bool get _edit => _mode != Mode.lihat;

  @override
  void initState() {
    super.initState();
    _isiForm();
  }

  @override
  void dispose() {
    _tab.dispose();
    for (final c in [
      _kode,
      _judul,
      _ringkasan,
      _faktor,
      _gejala,
      _pencegahan,
      _foto,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _isiForm() {
    final data = store.items;
    _posisi = data.isEmpty ? 0 : _posisi.clamp(0, data.length - 1);
    final Info? i = data.isEmpty ? null : data[_posisi];
    _kode.text = i?.kode ?? '';
    _judul.text = i?.judul ?? '';
    _ringkasan.text = i?.ringkasan ?? '';
    _faktor.text = i?.faktorRisiko ?? '';
    _gejala.text = i?.gejala ?? '';
    _pencegahan.text = i?.pencegahan ?? '';
    _foto.text = i?.foto ?? '';
    _kategori = i?.kategori ?? Info.kategoriList.first;
  }

  void _ke(int posisi) => setState(() {
    _posisi = posisi;
    _isiForm();
  });

  void _pesan(String teks) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(teks)));

  void _tambah() {
    setState(() {
      _mode = Mode.tambah;
      for (final c in [_judul, _ringkasan, _faktor, _gejala, _pencegahan]) {
        c.clear();
      }
      _foto.clear();
      _kategori = Info.kategoriList.first;
      var n = store.items.length + 1;
      String kode() => 'KSH-${n.toString().padLeft(2, '0')}';
      while (store.kodeDipakai(kode())) {
        n++;
      }
      _kode.text = kode();
    });
    _tab.animateTo(0);
  }

  void _ubah() {
    if (store.items.isEmpty) return;
    setState(() => _mode = Mode.ubah);
    _tab.animateTo(0);
  }

  void _batal() => setState(() {
    _mode = Mode.lihat;
    _form.currentState?.reset();
    _isiForm();
  });

  Future<void> _simpan() async {
    // Form hanya ada saat tab Data tampil.
    if (_form.currentState == null) {
      _tab.animateTo(0);
      _pesan('Periksa isian, lalu tekan Simpan lagi');
      return;
    }
    if (!_form.currentState!.validate()) return;
    final info = Info(
      kode: _kode.text.trim(),
      judul: _judul.text.trim(),
      kategori: _kategori,
      ringkasan: _ringkasan.text.trim(),
      faktorRisiko: _faktor.text.trim(),
      gejala: _gejala.text.trim(),
      pencegahan: _pencegahan.text.trim(),
      foto: _foto.text.trim(),
    );
    final baru = _mode == Mode.tambah;
    try {
      baru ? await store.tambah(info) : await store.ubah(_posisi, info);
    } catch (e) {
      if (mounted) _pesan('Gagal menyimpan: $e');
      return;
    }
    if (!mounted) return;
    setState(() {
      _mode = Mode.lihat;
      if (baru) _posisi = store.items.length - 1;
      _isiForm();
    });
    _pesan('Data tersimpan');
  }

  Future<void> _hapus() async {
    if (store.items.isEmpty) return;
    final yakin = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus data'),
        content: Text('Hapus "${store.items[_posisi].judul}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    await store.hapus(_posisi);
    if (!mounted) return;
    setState(_isiForm);
    _pesan('Data dihapus');
  }

  Future<void> _refresh() async {
    await store.load();
    if (!mounted) return;
    setState(_isiForm);
    _pesan('Data dimuat ulang');
  }

  Future<void> _cari() async {
    var kata = '';
    final hasil = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Cari data'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Kode atau judul'),
          onChanged: (v) => kata = v,
          onSubmitted: (v) => Navigator.pop(c, v),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(c, kata),
            child: const Text('Cari'),
          ),
        ],
      ),
    );
    if (!mounted || hasil == null || hasil.trim().isEmpty) return;
    final i = store.items.indexWhere((e) => e.cocok(hasil));
    if (i < 0) {
      _pesan('Data tidak ditemukan');
    } else {
      _ke(i);
      _tab.animateTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.white,
          child: TabBar(
            controller: _tab,
            tabs: const [
              Tab(icon: Icon(Icons.edit_note), text: 'Data'),
              Tab(icon: Icon(Icons.table_chart), text: 'List Data'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tab,
            children: [_formData(), _tabel()],
          ),
        ),
        _toolbar(),
      ],
    );
  }

  Widget _formData() {
    final nomor = store.items.isEmpty ? 0 : _posisi + 1;
    return Form(
      key: _form,
      // SingleChildScrollView agar semua isian tetap ada saat divalidasi.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('Form Data Kesehatan', style: judulBagian),
                ),
                Text(
                  _mode == Mode.tambah
                      ? 'Data baru'
                      : 'Record $nomor / ${store.items.length}',
                  style: keterangan,
                ),
              ],
            ),
            const SizedBox(height: 12),
            _isian(
              _kode,
              'Kode Informasi',
              wajib: true,
              validator: (v) {
                final dipakai = store.kodeDipakai(
                  v,
                  kecuali: _mode == Mode.ubah ? _posisi : null,
                );
                return dipakai ? 'Kode sudah dipakai' : null;
              },
            ),
            _isian(_judul, 'Nama Penyakit / Judul Artikel', wajib: true),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DropdownButtonFormField<String>(
                key: ValueKey('$_mode-$_posisi-$_kategori'),
                initialValue: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori Kesehatan',
                ),
                items: [
                  for (final k in Info.kategoriList)
                    DropdownMenuItem(value: k, child: Text(k)),
                ],
                onChanged: _edit ? (v) => _kategori = v! : null,
              ),
            ),
            _isian(
              _ringkasan,
              'Pengertian / Gejala / Ringkasan',
              wajib: true,
              baris: 2,
            ),
            _isian(_faktor, 'Faktor Risiko (opsional)', baris: 2),
            _isian(_gejala, 'Gejala Umum (opsional)', baris: 2),
            _isian(
              _pencegahan,
              'Pencegahan / Tips Sehat',
              wajib: true,
              baris: 2,
            ),
            _isian(_foto, 'Nama File / URL Foto Ilustrasi'),
            Row(
              children: [
                ListenableBuilder(
                  listenable: _foto,
                  builder: (_, _) =>
                      Foto(_foto.text.trim(), kategori: _kategori, ukuran: 72),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Pratinjau foto', style: keterangan),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _isian(
    TextEditingController c,
    String label, {
    bool wajib = false,
    int baris = 1,
    String? Function(String)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        readOnly: !_edit,
        minLines: baris,
        maxLines: baris == 1 ? 1 : 5,
        decoration: InputDecoration(labelText: label),
        validator: (v) {
          final teks = v?.trim() ?? '';
          if (wajib && teks.isEmpty) return 'Wajib diisi';
          return validator?.call(teks);
        },
      ),
    );
  }

  Widget _tabel() {
    final data = store.items;
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            'Tabel Informasi Kesehatan  |  Total: ${data.length} data',
            style: judulKartu,
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            dataRowMaxHeight: 72,
            columns: const [
              DataColumn(label: Text('No')),
              DataColumn(label: Text('Kode')),
              DataColumn(label: Text('Judul')),
              DataColumn(label: Text('Kategori')),
              DataColumn(label: Text('Ringkasan')),
              DataColumn(label: Text('Pencegahan / Tips')),
            ],
            rows: [
              for (var i = 0; i < data.length; i++)
                DataRow(
                  selected: i == _posisi,
                  onSelectChanged: _edit ? null : (_) => _ke(i),
                  cells: [
                    DataCell(Text('${i + 1}')),
                    DataCell(Text(data[i].kode)),
                    DataCell(_sel(data[i].judul, 130)),
                    DataCell(Text(data[i].kategori)),
                    DataCell(_sel(data[i].ringkasan, 200)),
                    DataCell(_sel(data[i].pencegahan, 200)),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sel(String teks, double lebar) => SizedBox(
    width: lebar,
    child: Text(teks, maxLines: 3, overflow: TextOverflow.ellipsis),
  );

  Widget _toolbar() {
    final n = store.items.length;
    Widget tombol(IconData ikon, String label, VoidCallback? aksi) {
      return TextButton(
        onPressed: aksi,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon),
            Text(label, style: const TextStyle(fontSize: 11)),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      color: hijauMuda,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Wrap(
        alignment: WrapAlignment.center,
        children: _edit
            ? [
                tombol(Icons.save, 'Simpan', _simpan),
                tombol(Icons.close, 'Batal', _batal),
              ]
            : [
                tombol(
                  Icons.first_page,
                  'First',
                  _posisi > 0 ? () => _ke(0) : null,
                ),
                tombol(
                  Icons.chevron_left,
                  'Prev',
                  _posisi > 0 ? () => _ke(_posisi - 1) : null,
                ),
                tombol(
                  Icons.chevron_right,
                  'Next',
                  _posisi < n - 1 ? () => _ke(_posisi + 1) : null,
                ),
                tombol(
                  Icons.last_page,
                  'Last',
                  _posisi < n - 1 ? () => _ke(n - 1) : null,
                ),
                tombol(Icons.refresh, 'Refresh', _refresh),
                tombol(Icons.add_circle, 'Tambah', _tambah),
                tombol(Icons.edit, 'Edit', n > 0 ? _ubah : null),
                tombol(Icons.delete, 'Hapus', n > 0 ? _hapus : null),
                tombol(Icons.search, 'Cari', _cari),
              ],
      ),
    );
  }
}
