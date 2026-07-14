import 'package:flutter/material.dart';
import '../../../data/local/food_data.dart';
import '../../../data/models/food_model.dart';

class CatalogTabScreen extends StatefulWidget {
  final Function(FoodModel)? onFoodAdded;

  const CatalogTabScreen({super.key, this.onFoodAdded});

  @override
  State<CatalogTabScreen> createState() => _CatalogTabScreenState();
}

class _CatalogTabScreenState extends State<CatalogTabScreen> {
  List<FoodModel> filteredFoods = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredFoods = LocalFoodData.indonesianFoods;
  }

  void _filterSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredFoods = LocalFoodData.indonesianFoods;
      } else {
        filteredFoods = LocalFoodData.indonesianFoods
            .where(
              (food) => food.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: _searchController,
              onChanged: _filterSearch,
              decoration: InputDecoration(
                hintText: 'Cari nasi padang, gorengan, es teh...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF2ECC71)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredFoods.isEmpty
                  ? const Center(
                      child: Text(
                        'Makanan tidak ditemukan 😅',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredFoods.length,
                      itemBuilder: (context, index) {
                        return _buildFoodItemCard(filteredFoods[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodItemCard(FoodModel food) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getCategoryColor(food.category).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                food.category,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: _getCategoryColor(food.category),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Porsi: ${food.servingSize} | P: ${food.protein}g K: ${food.carbs}g L: ${food.fat}g',
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${food.calories.toInt()} kkal',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                    fontSize: 15,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.add_circle,
                    color: Color(0xFF2ECC71),
                    size: 28,
                  ),
                  onPressed: () {
                    if (widget.onFoodAdded != null) {
                      widget.onFoodAdded!(food);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${food.name} ditambahkan!'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Makanan Berat':
        return Colors.deepOrange;
      case 'Camilan':
        return Colors.orange;
      case 'Minuman':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}
