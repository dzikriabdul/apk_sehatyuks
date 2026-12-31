import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'info.dart';
import 'seed.dart';

/// Penyimpanan data permanen (SharedPreferences, format JSON).
class Store extends ChangeNotifier {
  static const _kunci = 'data_kesehatan';

  List<Info> _items = [];
  List<Info> get items => List.unmodifiable(_items);

  List<Info> kategori(String nama) =>
      _items.where((e) => e.kategori == nama).toList();

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final teks = prefs.getString(_kunci);
    if (teks == null) {
      _items = List.of(dataAwal);
    } else {
      _items = (jsonDecode(teks) as List)
          .map((e) => Info.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    notifyListeners();
  }

  bool kodeDipakai(String kode, {int? kecuali}) {
    for (var i = 0; i < _items.length; i++) {
      if (i != kecuali && _items[i].kode.toLowerCase() == kode.toLowerCase()) {
        return true;
      }
    }
    return false;
  }

  Future<void> tambah(Info info) => _simpan([..._items, info]);

  Future<void> ubah(int index, Info info) =>
      _simpan(List.of(_items)..[index] = info);

  Future<void> hapus(int index) => _simpan(List.of(_items)..removeAt(index));

  Future<void> _simpan(List<Info> baru) async {
    final prefs = await SharedPreferences.getInstance();
    final ok = await prefs.setString(
      _kunci,
      jsonEncode(baru.map((e) => e.toJson()).toList()),
    );
    if (!ok) throw Exception('Data gagal disimpan');
    _items = baru;
    notifyListeners();
  }
}

final store = Store();
