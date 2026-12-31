import 'package:flutter/material.dart';

const hijauUtama = Color(0xFF2E7D32);
const hijauTua = Color(0xFF1B5E20);
const hijauSegar = Color(0xFF66BB6A);
const hijauMuda = Color(0xFFE8F5E9);
const latar = Color(0xFFF7FAF7);
const teksUtama = Color(0xFF1F2937);
const teksSekunder = Color(0xFF5F6B62);

const judulBagian = TextStyle(
  fontFamily: 'Poppins',
  fontWeight: FontWeight.w600,
  fontSize: 16,
  color: hijauTua,
);

const judulKartu = TextStyle(
  fontFamily: 'Poppins',
  fontWeight: FontWeight.w500,
  fontSize: 14,
  color: teksUtama,
);

const keterangan = TextStyle(fontSize: 12, color: teksSekunder);

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: latar,
    colorScheme: ColorScheme.fromSeed(
      seedColor: hijauUtama,
      primary: hijauUtama,
      surface: Colors.white,
      onSurface: teksUtama,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: hijauUtama,
      foregroundColor: Colors.white,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Colors.white,
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: hijauMuda,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(),
    ),
  );
}
