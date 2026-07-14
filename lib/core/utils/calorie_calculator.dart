class CalorieCalculator {
  // Menghitung Basal Metabolic Rate (BMR)
  static double calculateBMR({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) {
    if (gender.toLowerCase() == 'male') {
      return (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      return (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
  }

  // Menghitung Total Daily Energy Expenditure (TDEE) / Target Kalori
  static double calculateTDEE({
    required double bmr,
    required String activityLevel,
  }) {
    switch (activityLevel.toLowerCase()) {
      case 'sedentary': // Jarang olahraga
        return bmr * 1.2;
      case 'lightly_active': // 1-3 hari/minggu
        return bmr * 1.375;
      case 'moderately_active': // 3-5 hari/minggu
        return bmr * 1.55;
      case 'very_active': // 6-7 hari/minggu
        return bmr * 1.725;
      default:
        return bmr * 1.2;
    }
  }
}
