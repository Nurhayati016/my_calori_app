import 'package:flutter/material.dart';
import '../../../data/models/food_model.dart';
import '../../analytics/screens/history_chart_screen.dart';
import '../../food_catalog/screens/catalog_tab_screen.dart';
import '../../profile/screens/user_profile_screen.dart';
import 'home_tab_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final String userId; // <--- SOLUSI: Menampung userId dari halaman login

  const MainNavigationScreen({
    super.key,
    required this.userId, // <--- SOLUSI: Mewajibkan parameter userId saat dipanggil
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<FoodModel> _consumedFoodsToday = [];
  double _targetCalorie = 2100.0;

  final Map<String, double> _weeklyCaloriesData = {
    'Sen': 1850.0,
    'Sel': 2100.0,
    'Rab': 2300.0,
    'Kam': 1950.0,
    'Jum': 0.0,
    'Sab': 0.0,
    'Min': 0.0,
  };

  String _getCurrentDayKey() {
    int weekday = DateTime.now().weekday;
    switch (weekday) {
      case DateTime.monday:
        return 'Sen';
      case DateTime.tuesday:
        return 'Sel';
      case DateTime.wednesday:
        return 'Rab';
      case DateTime.thursday:
        return 'Kam';
      case DateTime.friday:
        return 'Jum';
      case DateTime.saturday:
        return 'Sab';
      case DateTime.sunday:
        return 'Min';
      default:
        return 'Sen';
    }
  }

  void _syncCaloriesToCurrentDay() {
    double totalToday = _consumedFoodsToday.fold(
      0,
      (sum, item) => sum + item.calories,
    );
    String todayKey = _getCurrentDayKey();
    _weeklyCaloriesData[todayKey] = totalToday;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeTabScreen(
            consumedFoods: _consumedFoodsToday,
            targetCalorie: _targetCalorie,
            onTargetChanged: (newTarget) {
              setState(() {
                _targetCalorie = newTarget;
              });
            },
            onFoodsChanged: () {
              setState(() {
                _syncCaloriesToCurrentDay();
              });
            },
          ),
          CatalogTabScreen(
            // Catatan: Jika CatalogTabScreen Anda nantinya butuh userId untuk dialog tambah makanan,
            // Anda tinggal mengoperasikan `widget.userId` ke dalamnya di sini.
            onFoodAdded: (newFood) {
              setState(() {
                _consumedFoodsToday.add(newFood);
                _syncCaloriesToCurrentDay();
              });
            },
          ),
          HistoryChartScreen(
            weeklyCaloriesData: _weeklyCaloriesData,
            targetCalorie: _targetCalorie,
          ),
          // Jika UserProfileScreen membutuhkan pemfilteran data sesuai user yang masuk:
          UserProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2ECC71),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Cari Kalori',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
