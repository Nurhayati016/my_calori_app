import 'package:flutter/material.dart';

class HistoryChartScreen extends StatelessWidget {
  final Map<String, double> weeklyCaloriesData;
  final double targetCalorie;

  const HistoryChartScreen({
    super.key,
    required this.weeklyCaloriesData,
    required this.targetCalorie,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> weeklyData = [
      {'day': 'Sen', 'calories': weeklyCaloriesData['Sen'] ?? 0.0},
      {'day': 'Sel', 'calories': weeklyCaloriesData['Sel'] ?? 0.0},
      {'day': 'Rab', 'calories': weeklyCaloriesData['Rab'] ?? 0.0},
      {'day': 'Kam', 'calories': weeklyCaloriesData['Kam'] ?? 0.0},
      {'day': 'Jum', 'calories': weeklyCaloriesData['Jum'] ?? 0.0},
      {'day': 'Sab', 'calories': weeklyCaloriesData['Sab'] ?? 0.0},
      {'day': 'Min', 'calories': weeklyCaloriesData['Min'] ?? 0.0},
    ];

    int disciplinedDays = 0;
    for (var data in weeklyData) {
      if (data['calories'] > 0 && data['calories'] <= targetCalorie) {
        disciplinedDays++;
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Riwayat 7 Hari Terakhir',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Pantau konsistensi asupan kalori mingguanmu',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Asupan vs Target (${targetCalorie.toInt()} kkal)',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2ECC71),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    height: 160,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: weeklyData.map((data) {
                        double calories = data['calories'];
                        bool isOverTarget = calories > targetCalorie;
                        double barHeightPercentage = calories / 2500.0;
                        if (barHeightPercentage > 1.0) {
                          barHeightPercentage = 1.0;
                        }

                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              calories.toInt().toString(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: isOverTarget ? Colors.red : Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: FractionallySizedBox(
                                heightFactor: barHeightPercentage == 0
                                    ? 0.01
                                    : barHeightPercentage,
                                child: Container(
                                  width: 14,
                                  decoration: BoxDecoration(
                                    color: calories == 0
                                        ? Colors.grey.shade200
                                        : (isOverTarget
                                              ? Colors.orange
                                              : const Color(0xFF2ECC71)),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data['day'],
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Ringkasan Evaluasi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF2ECC71),
                    size: 28,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Disiplin Kalori',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Kamu berhasil menjaga kalori di bawah atau sesuai target selama $disciplinedDays hari dalam seminggu ini.',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
