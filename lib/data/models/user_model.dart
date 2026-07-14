class UserModel {
  final String id;
  final String name;
  final String gender;
  final int age;
  final double height;
  final double weight;
  final String activityLevel;
  final double dailyCalorieTarget;

  UserModel({
    required this.id,
    required this.name,
    required this.gender,
    required this.age,
    required this.height,
    required this.weight,
    required this.activityLevel,
    required this.dailyCalorieTarget,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'age': age,
      'height': height,
      'weight': weight,
      'activityLevel': activityLevel,
      'dailyCalorieTarget': dailyCalorieTarget,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      gender: map['gender'] ?? '',
      age: map['age'] ?? 0,
      height: (map['height'] as num).toDouble(),
      weight: (map['weight'] as num).toDouble(),
      activityLevel: map['activityLevel'] ?? '',
      dailyCalorieTarget: (map['dailyCalorieTarget'] as num).toDouble(),
    );
  }
}
