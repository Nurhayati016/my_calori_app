import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../../../data/models/log_model.dart';

class MealListSection extends StatelessWidget {
  final List<LogModel> dailyLogs;
  final Function(String logId)? onDeleteLog;

  const MealListSection({super.key, required this.dailyLogs, this.onDeleteLog});

  @override
  Widget build(BuildContext context) {
    // Memisahkan data log berdasarkan kategori waktu makan
    final breakfastLogs = dailyLogs
        .where((log) => log.mealTime.toLowerCase() == 'breakfast')
        .toList();
    final lunchLogs = dailyLogs
        .where((log) => log.mealTime.toLowerCase() == 'lunch')
        .toList();
    final dinnerLogs = dailyLogs
        .where((log) => log.mealTime.toLowerCase() == 'dinner')
        .toList();
    final snackLogs = dailyLogs
        .where((log) => log.mealTime.toLowerCase() == 'snack')
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Daftar Konsumsi Hari Ini', style: AppStyles.heading2),
        const SizedBox(height: 4),
        const Text(
          'Geser atau ketuk ikon untuk menghapus jika terjadi salah input',
          style: AppStyles.subtitle,
        ),
        const SizedBox(height: 16),

        // --- SECTION SECTIONS ---
        _buildMealCategorySection(
          context,
          'Makan Pagi 🍳',
          breakfastLogs,
          Icons.wb_twighlight,
        ),
        _buildMealCategorySection(
          context,
          'Makan Siang ☀️',
          lunchLogs,
          Icons.wb_sunny_rounded,
        ),
        _buildMealCategorySection(
          context,
          'Makan Malam 🌙',
          dinnerLogs,
          Icons.nightlight_round,
        ),
        _buildMealCategorySection(
          context,
          'Camilan / Lainnya 🍿',
          snackLogs,
          Icons.local_pizza_rounded,
        ),
      ],
    );
  }

  // Widget pembantu untuk membungkus kategori waktu makan secara modular
  Widget _buildMealCategorySection(
    BuildContext context,
    String title,
    List<LogModel> logs,
    IconData icon,
  ) {
    double totalSectionCalories = logs.fold(
      0,
      (sum, item) => sum + item.totalCaloriesIngested,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppStyles.cardDecoration,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded:
              logs.isNotEmpty, // Otomatis terbuka jika ada isinya
          leading: Icon(icon, color: AppColors.primary),
          title: Text(title, style: AppStyles.bodyBold),
          trailing: Text(
            '${totalSectionCalories.toInt()} kkal',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
              fontSize: 14,
            ),
          ),
          children: [
            if (logs.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  'Belum ada makanan yang dicatat',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: logs.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, color: Color(0xFFF1F1F1)),
                itemBuilder: (context, index) {
                  final log = logs[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    title: Text(
                      log.foodName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      'Porsi: ${log.portion}x',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${log.totalCaloriesIngested.toInt()} kkal',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppColors.textMain,
                          ),
                        ),
                        if (onDeleteLog != null) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: AppColors.danger,
                              size: 20,
                            ),
                            onPressed: () => onDeleteLog!(log.logId),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
