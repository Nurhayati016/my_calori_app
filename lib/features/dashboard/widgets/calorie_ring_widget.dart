import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CalorieRingWidget extends StatelessWidget {
  final double targetCalorie;
  final double consumedCalorie;

  const CalorieRingWidget({
    super.key,
    required this.targetCalorie,
    required this.consumedCalorie,
  });

  @override
  Widget build(BuildContext context) {
    // Menghitung sisa kalori, jika minus (surplus) diatur tetap tampil 0 atau minus
    double remainingCalorie = targetCalorie - consumedCalorie;

    // Menghitung persentase progres untuk lingkaran (maksimal 1.0 agar lingkaran tidak kelebihan putaran)
    double progressRatio = consumedCalorie / targetCalorie;
    if (progressRatio > 1.0) progressRatio = 1.0;

    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // --- KANVAS LINGKARAN PROGRES ---
          SizedBox(
            width: 200,
            height: 200,
            child: CustomPaint(
              painter: _CalorieRingPainter(progress: progressRatio),
            ),
          ),

          // --- TEKS INFORMASI DI DALAM LINGKARAN ---
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                remainingCalorie >= 0 ? '${remainingCalorie.toInt()}' : '0',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: remainingCalorie >= 0
                      ? AppColors.textMain
                      : AppColors.danger,
                ),
              ),
              Text(
                remainingCalorie >= 0
                    ? 'kkal Sisa'
                    : 'Surplus! (${(remainingCalorie * -1).toInt()} kkal)',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: remainingCalorie >= 0
                      ? AppColors.textSecondary
                      : AppColors.danger,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Target: ${targetCalorie.toInt()} kkal',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- LOGIKA MENGGAMBAR LINGKARAN (CUSTOM PAINTER) ---
class _CalorieRingPainter extends CustomPainter {
  final double progress;

  _CalorieRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius =
        min(size.width / 2, size.height / 2) -
        10; // 10 adalah padding tepi kuas
    const strokeWidth = 14.0;

    // 1. Gambar Lingkaran Latar Belakang (Abu-abu tipis)
    final backgroundPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, backgroundPaint);

    // 2. Gambar Lingkaran Progres Berwarna Hijau Utama
    final progressPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap =
          StrokeCap.round; // Membuat ujung garis lingkaran melengkung halus

    // Sudut atas lingkaran komputer dimulai dari kanan (0 derajat),
    // kita kurangi -pi/2 agar putaran dimulai tepat dari atas jam 12.
    const startAngle = -pi / 2;
    final sweepAngle = 2 * pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CalorieRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
