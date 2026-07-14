import 'dart:io';
import 'package:flutter/foundation.dart'; // Ditambahkan untuk kIsWeb
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// --- MODEL DATA USER ---
class UserModel {
  String name;
  double height; // dalam cm
  double weight; // dalam kg
  int age;
  String gender; // 'male' atau 'female'
  String
  activityLevel; // 'sedentary', 'light', 'moderate', 'active', 'very_active'
  double dailyCalorieTarget;

  UserModel({
    required this.name,
    required this.height,
    required this.weight,
    required this.age,
    required this.gender,
    required this.activityLevel,
    required this.dailyCalorieTarget,
  });
}

// --- HALAMAN UTAMA PROFIL KESEHATAN ---
class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final UserModel _currentUser = UserModel(
    name: "Budi Santoso",
    height: 170.0,
    weight: 65.0,
    age: 24,
    gender: "male",
    activityLevel: "moderate",
    dailyCalorieTarget: 2200.0,
  );

  String? _selectedImagePath; // Untuk menyimpan path di Mobile (Android/iOS)
  Uint8List? _webImageBytes; // Untuk menyimpan data gambar di Flutter Web
  final ImagePicker _picker = ImagePicker();

  // Fungsi mengambil gambar yang mendukung Mobile & Web secara bersamaan
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        if (kIsWeb) {
          // Jika di Web, baca file sebagai Bytes data
          final Uint8List bytes = await pickedFile.readAsBytes();
          setState(() {
            _webImageBytes = bytes;
            _selectedImagePath = pickedFile.path;
          });
        } else {
          // Jika di Mobile, gunakan path file biasa
          setState(() {
            _selectedImagePath = pickedFile.path;
          });
        }
      }
    } catch (e) {
      debugPrint("Error mengambil gambar: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal mengambil gambar")));
    }
  }

  void _showImageSourceBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF2ECC71)),
                title: const Text('Ambil dari Kamera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Color(0xFF2ECC71),
                ),
                title: const Text('Pilih dari Galeri'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  double _calculateDailyCalories(
    double w,
    double h,
    int age,
    String gender,
    String activity,
  ) {
    double bmr;
    if (gender == 'male') {
      bmr = 88.362 + (13.397 * w) + (4.799 * h) - (5.677 * age);
    } else {
      bmr = 447.593 + (9.247 * w) + (3.098 * h) - (4.330 * age);
    }

    double multiplier = 1.2;
    switch (activity) {
      case 'light':
        multiplier = 1.375;
        break;
      case 'moderate':
        multiplier = 1.55;
        break;
      case 'active':
        multiplier = 1.725;
        break;
      case 'very_active':
        multiplier = 1.9;
        break;
    }
    return bmr * multiplier;
  }

  String _getActivityLabel(String value) {
    switch (value) {
      case 'sedentary':
        return 'Jarang Olahraga';
      case 'light':
        return 'Ringan (1-3 hari/minggu)';
      case 'moderate':
        return 'Sedang (3-5 hari/minggu)';
      case 'active':
        return 'Berat (6-7 hari/minggu)';
      case 'very_active':
        return 'Sangat Berat / Atlet';
      default:
        return 'Tidak Diketahui';
    }
  }

  String _getStatusIMT(double imt) {
    if (imt < 18.5) return "Kurus (Kurang)";
    if (imt >= 18.5 && imt < 25.0) return "Normal (Ideal)";
    if (imt >= 25.0 && imt < 30.0) return "Kelebihan Berat Badan";
    return "Obesitas";
  }

  void _showEditProfileDialog() {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: _currentUser.name);
    final heightCtrl = TextEditingController(
      text: _currentUser.height.toInt().toString(),
    );
    final weightCtrl = TextEditingController(
      text: _currentUser.weight.toInt().toString(),
    );
    final ageCtrl = TextEditingController(text: _currentUser.age.toString());

    String tempGender = _currentUser.gender;
    String tempActivity = _currentUser.activityLevel;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Edit Profil Kesehatan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              content: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: nameCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Nama Lengkap',
                            icon: Icon(Icons.person),
                          ),
                          validator: (v) =>
                              v!.isEmpty ? 'Nama tidak boleh kosong' : null,
                        ),
                        TextFormField(
                          controller: heightCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Tinggi Badan (cm)',
                            icon: Icon(Icons.accessibility_new),
                          ),
                          validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                        ),
                        TextFormField(
                          controller: weightCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Berat Badan (kg)',
                            icon: Icon(Icons.monitor_weight),
                          ),
                          validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                        ),
                        TextFormField(
                          controller: ageCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Umur (Tahun)',
                            icon: Icon(Icons.cake),
                          ),
                          validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                        ),
                        const SizedBox(height: 15),
                        DropdownButtonFormField<String>(
                          initialValue: tempGender,
                          decoration: const InputDecoration(
                            labelText: 'Jenis Kelamin',
                            icon: Icon(Icons.wc),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'male',
                              child: Text('Laki-laki'),
                            ),
                            DropdownMenuItem(
                              value: 'female',
                              child: Text('Perempuan'),
                            ),
                          ],
                          onChanged: (val) =>
                              setDialogState(() => tempGender = val!),
                        ),
                        const SizedBox(height: 15),
                        DropdownButtonFormField<String>(
                          initialValue: tempActivity,
                          decoration: const InputDecoration(
                            labelText: 'Aktivitas Fisik',
                            icon: Icon(Icons.directions_run),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'sedentary',
                              child: Text('Jarang Olahraga'),
                            ),
                            DropdownMenuItem(
                              value: 'light',
                              child: Text('Ringan (1-3 hari/mgg)'),
                            ),
                            DropdownMenuItem(
                              value: 'moderate',
                              child: Text('Sedang (3-5 hari/mgg)'),
                            ),
                            DropdownMenuItem(
                              value: 'active',
                              child: Text('Berat (6-7 hari/mgg)'),
                            ),
                            DropdownMenuItem(
                              value: 'very_active',
                              child: Text('Sangat Aktif / Atlet'),
                            ),
                          ],
                          onChanged: (val) =>
                              setDialogState(() => tempActivity = val!),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Batal',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2ECC71),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      double h = double.parse(heightCtrl.text);
                      double w = double.parse(weightCtrl.text);
                      int age = int.parse(ageCtrl.text);

                      double targetCalorie = _calculateDailyCalories(
                        w,
                        h,
                        age,
                        tempGender,
                        tempActivity,
                      );

                      setState(() {
                        _currentUser.name = nameCtrl.text;
                        _currentUser.height = h;
                        _currentUser.weight = w;
                        _currentUser.age = age;
                        _currentUser.gender = tempGender;
                        _currentUser.activityLevel = tempActivity;
                        _currentUser.dailyCalorieTarget = targetCalorie;
                      });

                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Profil Berhasil Diperbarui"),
                        ),
                      );
                    }
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildDataTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2ECC71), size: 26),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black.withOpacity(0.64),
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi pembantu untuk render gambar berdasarkan Platform (Web vs Mobile)
  Widget _buildProfileImage() {
    if (kIsWeb && _webImageBytes != null) {
      return Image.memory(_webImageBytes!, fit: BoxFit.cover);
    } else if (!kIsWeb && _selectedImagePath != null) {
      return Image.file(File(_selectedImagePath!), fit: BoxFit.cover);
    }
    return const Icon(Icons.person, size: 60, color: Color(0xFF2ECC71));
  }

  @override
  Widget build(BuildContext context) {
    double heightInMeter = _currentUser.height / 100;
    double imt = _currentUser.weight / (heightInMeter * heightInMeter);
    String statusImt = _getStatusIMT(imt);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text(
          'Profil Kesehatan',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2ECC71),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.edit_note_rounded,
              color: Colors.white,
              size: 28,
            ),
            onPressed: _showEditProfileDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // --- FOTO PROFIL & NAMA ---
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      ClipOval(
                        child: Container(
                          width: 100,
                          height: 100,
                          color: const Color(0xFF2ECC71).withOpacity(0.2),
                          child:
                              _buildProfileImage(), // Menggunakan pembuat gambar pintar
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: _showImageSourceBottomSheet,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _currentUser.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Premium Member',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- KARTU TARGET KALORI & STATUS IMT ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2ECC71),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2ECC71).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Kebutuhan Energi Harianmu',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${_currentUser.dailyCalorieTarget.toInt()} kkal',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white30, height: 25),
                  Text(
                    'Status IMT Tubuh: $statusImt (${imt.toStringAsFixed(1)})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // --- RINGKASAN DATA FISIK ---
            _buildDataTile(
              Icons.accessibility_new,
              'Tinggi Badan',
              '${_currentUser.height.toInt()} cm',
            ),
            _buildDataTile(
              Icons.monitor_weight,
              'Berat Badan',
              '${_currentUser.weight.toInt()} kg',
            ),
            _buildDataTile(
              Icons.cake,
              'Umur Pengguna',
              '${_currentUser.age} Tahun',
            ),
            _buildDataTile(
              Icons.wc,
              'Jenis Kelamin',
              _currentUser.gender == 'male' ? 'Laki-laki' : 'Perempuan',
            ),
            _buildDataTile(
              Icons.directions_run,
              'Aktivitas Fisik',
              _getActivityLabel(_currentUser.activityLevel),
            ),
          ],
        ),
      ),
    );
  }
}
