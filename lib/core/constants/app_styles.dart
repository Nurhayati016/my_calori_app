import 'package:flutter/material.dart';
import 'app_colors.dart'; // Mengimpor palet warna agar sinkron

class AppStyles {
  // --- GAYA TULISAN (TYPOGRAPHY) ---

  // Gaya untuk Judul Besar (Contoh: Sapaan di Beranda atau Angka Kalori Utama)
  static const TextStyle heading1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
    letterSpacing: -0.5,
  );

  // Gaya untuk Judul Menu / Sub-bagian halaman
  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
  );

  // Gaya untuk Judul Kartu / Item List Makanan
  static const TextStyle bodyBold = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: AppColors.textMain,
  );

  // Gaya untuk Teks Konten Utama (Normal)
  static const TextStyle bodyNormal = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textMain,
  );

  // Gaya untuk Keterangan Kecil / Subtitle (Warna Abu-abu)
  static const TextStyle subtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // --- DEKORASI KOMPONEN (SHAPE & SHADOW) ---

  // Dekorasi standar untuk Kartu (Card) Makan atau Grafik
  static BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(14),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.03),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  );

  // Gaya dekorasi untuk kolom pencarian (Input Text Field)
  static InputDecoration searchFieldDecoration({required String hintText}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
      prefixIcon: const Icon(Icons.search, color: AppColors.primary),
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
