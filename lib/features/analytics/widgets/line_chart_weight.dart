import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';

class LineChartWeight extends StatelessWidget {
  const LineChartWeight({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy berat badan pengguna dalam 5 minggu terakhir (satuan kg)
    final List<double> weightData = [68.5, 67.2, 66.8, 65.9, 65.0];
    final List<String> weeks = ['Wk 1', 'Wk 2', 'Wk 3', 'Wk 4', 'Wk 5'];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Progres Berat Badan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Total turun 3.5 kg bulan ini',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Target: 62 kg',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // --- KANVAS GRAFIK GARIS ---
          SizedBox(
            height: 140,
            width: double.infinity,
            child: CustomPaint(painter: _LineChartPainter(data: weightData)),
          ),
          const SizedBox(height: 15),

          // --- LABEL SUMBU X (MINGGU) ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weeks
                .map(
                  (week) => Text(
                    week,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

// --- LOGIKA KUSTOM CANVAS GRAFIK GARIS ---
class _LineChartPainter extends CustomPainter {
  final List<double> data;
  _LineChartPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // Cari nilai tertinggi dan terendah untuk normalisasi tinggi grafik
    double maxVal = data.reduce((a, b) => a > b ? a : b) + 1;
    double minVal = data.reduce((a, b) => a < b ? a : b) - 1;
    double valRange = maxVal - minVal;

    double widthBetweenPoints = size.width / (data.length - 1);

    // 1. Konfigurasi Pen (Kuas) untuk Garis Grafik
    final pathPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    // 2. Konfigurasi Kuas untuk Efek Bayangan Gradasi di Bawah Garis (Gradient Fill)
    final fillPaint = Paint()..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    // Titik awal koordinat
    double getX(int index) => index * widthBetweenPoints;
    double getY(double value) {
      double ratio = (value - minVal) / valRange;
      return size.height -
          (ratio * size.height); // Membalik sumbu Y bawaan komputer
    }

    // Bangun jalur koordinat garis
    path.moveTo(getX(0), getY(data[0]));
    fillPath.moveTo(
      getX(0),
      size.height,
    ); // Start pojok kiri bawah untuk gradient area
    fillPath.lineTo(getX(0), getY(data[0]));

    for (int i = 1; i < data.length; i++) {
      path.lineTo(getX(i), getY(data[i]));
      fillPath.lineTo(getX(i), getY(data[i]));
    }

    fillPath.lineTo(getX(data.length - 1), size.height);
    fillPath.close();

    // Gambar efek gradasi warna di bawah grafik garis
    fillPaint.shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.primary.withValues(alpha: 0.3),
        AppColors.primary.withValues(alpha: 0.0),
      ],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    // Gambar garis utama grafik
    canvas.drawPath(path, pathPaint);

    // 3. Gambar Titik Lingkaran di Setiap Data Berat Badan
    final dotPaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;

    final dotBorderPaint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    for (int i = 0; i < data.length; i++) {
      Offset point = Offset(getX(i), getY(data[i]));

      // Gambar lingkaran putih di titik data
      canvas.drawCircle(point, 5, dotPaint);
      // Gambar garis tepi (border) lingkaran
      canvas.drawCircle(point, 5, dotBorderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
