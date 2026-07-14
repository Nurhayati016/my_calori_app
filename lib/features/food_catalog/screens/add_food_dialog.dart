import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/models/log_model.dart';

class AddFoodDialog extends StatefulWidget {
  final String userId;
  final String foodId;
  final String foodName;
  final double baseCalories;

  const AddFoodDialog({
    super.key,
    required this.userId,
    required this.foodId,
    required this.foodName,
    required this.baseCalories,
  });

  @override
  State<AddFoodDialog> createState() => _AddFoodDialogState();
}

class _AddFoodDialogState extends State<AddFoodDialog> {
  double _portion = 1.0;
  String _selectedMealTime = 'lunch';

  void _updatePortion(double change) {
    setState(() {
      _portion += change;
      if (_portion < 0.25) _portion = 0.25;
      if (_portion > 10.0) _portion = 10.0;
    });
  }

  void _saveLog() {
    final now = DateTime.now();
    final String dateString =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final String uniqueId = now.millisecondsSinceEpoch.toString();

    final newLog = LogModel(
      logId: uniqueId,
      userId: widget.userId,
      date: dateString,
      mealTime: _selectedMealTime,
      foodId: widget.foodId,
      foodName: widget.foodName,
      portion: _portion,
      totalCaloriesIngested: widget.baseCalories * _portion,
    );

    Navigator.pop(context, newLog);
  }

  @override
  Widget build(BuildContext context) {
    final double totalCalories = widget.baseCalories * _portion;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: AppColors.surface,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.foodName,
                    style: AppStyles.heading2,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(height: 20),
            const Text('Waktu Makan', style: AppStyles.bodyBold),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.border.withValues(alpha: 0.5),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedMealTime,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  items: const [
                    DropdownMenuItem(
                      value: 'breakfast',
                      child: Text('Makan Pagi 🍳'),
                    ),
                    DropdownMenuItem(
                      value: 'lunch',
                      child: Text('Makan Siang ☀️'),
                    ),
                    DropdownMenuItem(
                      value: 'dinner',
                      child: Text('Makan Malam 🌙'),
                    ),
                    DropdownMenuItem(value: 'snack', child: Text('Camilan 🍿')),
                  ],
                  onChanged: (value) =>
                      setState(() => _selectedMealTime = value!),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Jumlah Porsi', style: AppStyles.bodyBold),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPortionButton(Icons.remove, () => _updatePortion(-0.25)),
                Container(
                  width: 80,
                  alignment: Alignment.center,
                  child: Text(
                    _portion.toStringAsFixed(2).replaceAll('.00', ''),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain,
                    ),
                  ),
                ),
                _buildPortionButton(Icons.add, () => _updatePortion(0.25)),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Kalori',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Text(
                    '${totalCalories.toInt()} kkal',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(text: 'Tambah ke Jurnal', onPressed: _saveLog),
          ],
        ),
      ),
    );
  }

  Widget _buildPortionButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
    );
  }
}
