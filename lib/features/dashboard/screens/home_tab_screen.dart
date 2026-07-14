import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../data/models/food_model.dart';

class HomeTabScreen extends StatefulWidget {
  final List<FoodModel> consumedFoods;
  final double targetCalorie;
  final Function(double) onTargetChanged;
  final VoidCallback onFoodsChanged;

  const HomeTabScreen({
    super.key,
    required this.consumedFoods,
    required this.targetCalorie,
    required this.onTargetChanged,
    required this.onFoodsChanged,
  });

  @override
  State<HomeTabScreen> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends State<HomeTabScreen> {
  void _showEditTargetDialog() {
    final TextEditingController textController = TextEditingController(
      text: widget.targetCalorie.toInt().toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Target Kalori'),
          content: TextField(
            controller: textController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'Masukkan target kalori baru',
              suffixText: 'kkal',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  double? newTarget = double.tryParse(textController.text);
                  if (newTarget != null) {
                    widget.onTargetChanged(newTarget);
                  }
                }
                Navigator.pop(context);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double consumedCalorie = widget.consumedFoods.fold(
      0,
      (sum, item) => sum + item.calories,
    );
    double remainingCalorie = widget.targetCalorie - consumedCalorie;
    if (remainingCalorie < 0) remainingCalorie = 0;

    double percent = widget.targetCalorie > 0
        ? (consumedCalorie / widget.targetCalorie)
        : 0.0;
    if (percent > 1.0) percent = 1.0;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Selamat Siang!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(
              child: CircularPercentIndicator(
                radius: 100.0,
                lineWidth: 14.0,
                animation: true,
                animateFromLastPercent: true,
                percent: percent,
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      remainingCalorie.toInt().toString(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    const Text(
                      'kkal Sisa',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: const Color(0xFF2ECC71),
                backgroundColor: Colors.grey.shade200,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _showEditTargetDialog,
                    borderRadius: BorderRadius.circular(12),
                    child: _buildMacroInfo(
                      'Target (Klik Edit)',
                      '${widget.targetCalorie.toInt()} kkal',
                      Colors.blue,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMacroInfo(
                    'Terisi',
                    '${consumedCalorie.toInt()} kkal',
                    const Color(0xFF2ECC71),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Makanan Hari Ini',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            widget.consumedFoods.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'Belum ada makanan ditambahkan hari ini.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.consumedFoods.length,
                    itemBuilder: (context, index) {
                      final food = widget.consumedFoods[index];
                      return _buildFoodLogCard(
                        food.name,
                        food.category,
                        '${food.calories.toInt()} kkal',
                        index,
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroInfo(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodLogCard(
    String title,
    String mealTime,
    String calories,
    int index,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2ECC71).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.fastfood, color: Color(0xFF2ECC71)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(mealTime, style: const TextStyle(color: Colors.grey)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              calories,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.grey,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  widget.consumedFoods.removeAt(index);
                });
                widget
                    .onFoodsChanged(); // Trigger penyelarasan grafik secara instan
              },
            ),
          ],
        ),
      ),
    );
  }
}
