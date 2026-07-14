import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';

class FoodItemCard extends StatelessWidget {
  final String foodName;
  final double calories;
  final String servingSize; // Contoh: "1 porsi", "1 mangkok", "1 potong"
  final VoidCallback onAddPressed;

  const FoodItemCard({
    super.key,
    required this.foodName,
    required this.calories,
    required this.servingSize,
    required this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppStyles.cardDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap:
              onAddPressed, // Mengetuk seluruh area kartu juga akan membuka dialog porsi
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 14.0,
            ),
            child: Row(
              children: [
                // --- ICON KULINER ---
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.restaurant_menu_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 16),

                // --- TEKS INFORMASI MAKANAN ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        foodName,
                        style: AppStyles.bodyBold,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text('Acuan: $servingSize', style: AppStyles.subtitle),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // --- DATA ENERGI / KALORI ---
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${calories.toInt()}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const Text(
                      'kkal',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // --- TOMBOL AKSI CEPAT INKWELL ---
                IconButton(
                  onPressed: onAddPressed,
                  icon: const Icon(
                    Icons.add_circle_rounded,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  constraints: const BoxConstraints(),
                  padding: EdgeInsets.zero,
                  splashRadius: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
