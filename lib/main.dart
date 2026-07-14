import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart'; // Driver sqflite utama
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart'; // Driver khusus Web
import 'features/auth_onboarding/screens/login_screen.dart';

void main() {
  // 1. Pastikan binding widget Flutter siap
  WidgetsFlutterBinding.ensureInitialized();

  // 2. SOLUSI BENAR & SEDERHANA UNTUK WEB:
  // Langsung set databaseFactory menggunakan versi Web tanpa pengkondisian rumit
  databaseFactory = databaseFactoryFfiWeb;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriLokal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2ECC71)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
