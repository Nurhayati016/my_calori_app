class LogModel {
  final String logId;
  final String userId; // Menghubungkan log dengan user tertentu
  final String date;
  final String mealTime;
  final String foodId;
  final String foodName;
  final double portion;
  final double totalCaloriesIngested;

  LogModel({
    required this.logId,
    required this.userId,
    required this.date,
    required this.mealTime,
    required this.foodId,
    required this.foodName,
    required this.portion,
    required this.totalCaloriesIngested,
  });

  Map<String, dynamic> toMap() {
    return {
      'logId': logId,
      'userId': userId,
      'date': date,
      'mealTime': mealTime,
      'foodId': foodId,
      'foodName': foodName,
      'portion': portion,
      'totalCaloriesIngested': totalCaloriesIngested,
    };
  }

  factory LogModel.fromMap(Map<String, dynamic> map) {
    return LogModel(
      logId: map['logId'] ?? '',
      userId: map['userId'] ?? '',
      date: map['date'] ?? '',
      mealTime: map['mealTime'] ?? '',
      foodId: map['foodId'] ?? '',
      foodName: map['foodName'] ?? '',
      portion: (map['portion'] as num).toDouble(),
      totalCaloriesIngested: (map['totalCaloriesIngested'] as num).toDouble(),
    );
  }
}
