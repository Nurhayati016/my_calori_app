import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../dashboard/screens/main_navigation_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String
  userId; // <--- TAMBAHAN: Butuh userId agar bisa dioper ke MainNavigationScreen

  const ProfileSetupScreen({
    super.key,
    required this.userId, // <--- TAMBAHAN
  });

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _ageController = TextEditingController();

  String _selectedGender = 'male';
  String _selectedActivity = 'lightly_active';

  void _completeSetup() {
    // Di sini nantinya kamu bisa simpan data ke DatabaseHelper.instance.saveUserProfile(...)

    // PERBAIKAN: Kirim widget.userId ke MainNavigationScreen dan hapus kata kunci 'const'
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(userId: widget.userId),
      ),
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Lengkapi Profil', style: AppStyles.heading2),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ceritakan tentang tubuhmu agar kami bisa menghitung kebutuhan kalori yang tepat.',
              style: AppStyles.subtitle,
            ),
            const SizedBox(height: 30),

            // --- INPUT FIELDS ---
            _buildTextField(
              'Berat Badan (kg)',
              _weightController,
              Icons.monitor_weight,
            ),
            _buildTextField(
              'Tinggi Badan (cm)',
              _heightController,
              Icons.height,
            ),
            _buildTextField('Umur', _ageController, Icons.cake),

            // --- DROPDOWN GENDER ---
            const Text('Jenis Kelamin', style: AppStyles.bodyBold),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue:
                  _selectedGender, // Menggunakan value, bukan initialValue agar sinkron dengan setState
              items: const [
                DropdownMenuItem(value: 'male', child: Text('Laki-laki')),
                DropdownMenuItem(value: 'female', child: Text('Perempuan')),
              ],
              onChanged: (val) => setState(() => _selectedGender = val!),
              decoration: AppStyles.searchFieldDecoration(hintText: ''),
            ),
            const SizedBox(height: 20),

            // --- DROPDOWN AKTIVITAS ---
            const Text('Tingkat Aktivitas Harian', style: AppStyles.bodyBold),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedActivity, // Menggunakan value
              items: const [
                DropdownMenuItem(
                  value: 'sedentary',
                  child: Text('Jarang Olahraga'),
                ),
                DropdownMenuItem(
                  value: 'lightly_active',
                  child: Text('Olahraga Ringan'),
                ),
                DropdownMenuItem(
                  value: 'moderately_active',
                  child: Text('Aktif'),
                ),
              ],
              onChanged: (val) => setState(() => _selectedActivity = val!),
              decoration: AppStyles.searchFieldDecoration(hintText: ''),
            ),

            const SizedBox(height: 40),
            CustomButton(text: 'Selesai & Mulai', onPressed: _completeSetup),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.bodyBold),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: AppStyles.searchFieldDecoration(
            hintText: label,
          ).copyWith(prefixIcon: Icon(icon, color: AppColors.primary)),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
