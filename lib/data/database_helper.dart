import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/user_model.dart';
import 'models/log_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('nutrilokal.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    if (kIsWeb) {
      return openDatabase(filePath, version: 2);
    }
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 2, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {}

  // --- OPERASI AUTENTIKASI (DATA TERSIMPAN DI BROWSER) ---

  Future<String> registerUser(
    String name,
    String email,
    String password,
  ) async {
    final String newUserId = 'user_${DateTime.now().millisecondsSinceEpoch}';

    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      List<String> usersList = prefs.getStringList('web_users') ?? [];

      for (var u in usersList) {
        var userData = jsonDecode(u);
        if (userData['email'] == email) {
          throw Exception('Email ini sudah terdaftar!');
        }
      }

      var newAccount = {'id': newUserId, 'email': email, 'password': password};
      usersList.add(jsonEncode(newAccount));
      await prefs.setStringList('web_users', usersList);

      var newProfile = {
        'id': newUserId,
        'name': name,
        'gender': 'male',
        'age': 20,
        'height': 170.0,
        'weight': 60.0,
        'activityLevel': 'lightly_active',
        'dailyCalorieTarget': 2100.0,
      };
      await prefs.setString('profile_$newUserId', jsonEncode(newProfile));

      return newUserId;
    } else {
      final db = await instance.database;
      await db.insert('users', {
        'id': newUserId,
        'email': email,
        'password': password,
      });
      return newUserId;
    }
  }

  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      List<String> usersList = prefs.getStringList('web_users') ?? [];

      for (var u in usersList) {
        var userData = jsonDecode(u);
        if (userData['email'] == email && userData['password'] == password) {
          return Map<String, dynamic>.from(userData);
        }
      }
      return null;
    } else {
      final db = await instance.database;
      final res = await db.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: [email, password],
      );
      return res.isNotEmpty ? res.first : null;
    }
  }

  // --- OPERASI USER PROFILE (BISA DILIHAT LAGI DI HALAMAN PROFIL) ---

  Future<int> saveUserProfile(UserModel user) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_${user.id}', jsonEncode(user.toMap()));
      return 1;
    } else {
      final db = await instance.database;
      return await db.insert(
        'user_profile',
        user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<UserModel?> getUserProfile(String userId) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      String? data = prefs.getString('profile_$userId');
      if (data != null) {
        return UserModel.fromMap(jsonDecode(data));
      }
      return null;
    } else {
      final db = await instance.database;
      final maps = await db.query(
        'user_profile',
        where: 'id = ?',
        whereArgs: [userId],
        limit: 1,
      );
      return maps.isNotEmpty ? UserModel.fromMap(maps.first) : null;
    }
  }

  // --- OPERASI DAILY LOG (MAKANAN TERSIMPAN DAN TAMPIL DI BERANDA) ---

  Future<int> insertFoodLog(LogModel log) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      List<String> logs = prefs.getStringList('web_logs_${log.userId}') ?? [];
      logs.add(jsonEncode(log.toMap()));
      await prefs.setStringList('web_logs_${log.userId}', logs);
      return 1;
    } else {
      final db = await instance.database;
      return await db.insert('daily_log', log.toMap());
    }
  }

  Future<List<LogModel>> getLogsByDate(String date, String userId) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      List<String> logsData = prefs.getStringList('web_logs_$userId') ?? [];
      List<LogModel> filteredLogs = [];

      for (var l in logsData) {
        var map = jsonDecode(l);
        if (map['date'] == date) {
          filteredLogs.add(LogModel.fromMap(map));
        }
      }
      return filteredLogs;
    } else {
      final db = await instance.database;
      final result = await db.query(
        'daily_log',
        where: 'date = ? AND userId = ?',
        whereArgs: [date, userId],
      );
      return result.map((json) => LogModel.fromMap(json)).toList();
    }
  }

  // PERBAIKAN: Fungsi hapus log makanan di Web agar sinkron saat dihapus
  Future<int> deleteFoodLog(String logId) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();

      // Karena logId di Web disimpan per user, kita harus mencari di seluruh daftar log
      final allKeys = prefs.getKeys();
      for (var key in allKeys) {
        if (key.startsWith('web_logs_')) {
          List<String> logsData = prefs.getStringList(key) ?? [];
          List<String> updatedLogs = [];
          bool isDeleted = false;

          for (var l in logsData) {
            var map = jsonDecode(l);
            if (map['logId'] == logId) {
              isDeleted = true; // Lewati data ini (artinya dihapus)
            } else {
              updatedLogs.add(l);
            }
          }

          if (isDeleted) {
            await prefs.setStringList(key, updatedLogs);
            return 1;
          }
        }
      }
      return 0;
    } else {
      final db = await instance.database;
      return await db.delete(
        'daily_log',
        where: 'logId = ?',
        whereArgs: [logId],
      );
    }
  }

  Future close() async {}
}
