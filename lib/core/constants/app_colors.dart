import 'package:flutter/material.dart';

class AppColors {
  // --- WARNA UTAMA (PRIMARY) ---
  // Warna hijau segar khas tema kesehatan & nutrisi
  static const Color primary = Color(0xFF2ECC71);
  static const Color primaryDark = Color(0xFF27AE60);
  static const Color primaryLight = Color(0xFFE8F8F5);

  // --- WARNA AKSEN & STATUS ---
  // Digunakan untuk penanda gizi makro atau status surplus kalori
  static const Color accent = Color(0xFF3498DB); // Biru (Target / Karbohidrat)
  static const Color warning = Color(0xFFE67E22); // Oranye (Camilan / Lemak)
  static const Color danger = Color(
    0xFFE74C3C,
  ); // Merah (Surplus Berlebih / Protein)
  static const Color textDark = Color(
    0xFF2C3E50,
  ); // Navy gelap untuk teks utama

  // --- WARNA LATAR BELAKANG (BACKGROUND) ---
  // Menggunakan abu-abu super terang (off-white) agar aplikasi terlihat bersih dan modern
  static const Color background = Color(0xFFF9F9F9);
  static const Color surface = Colors.white; // Warna dasar untuk komponen Card

  // --- WARNA NETRAL ---
  static const Color textMain = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color border = Color(0xFFBDC3C7);
}
