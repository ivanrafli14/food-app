class NutritionResponse {
  Nutrition? nutrition;

  NutritionResponse({this.nutrition});

  NutritionResponse.fromJson(Map<String, dynamic> json) {
    nutrition = json['nutrition'] != null
        ? new Nutrition.fromJson(json['nutrition'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.nutrition != null) {
      data['nutrition'] = this.nutrition!.toJson();
    }
    return data;
  }
}

class Nutrition {
  int? calories;
  int? carbs;
  int? fat;
  int? fiber;
  int? protein;

  Nutrition({this.calories, this.carbs, this.fat, this.fiber, this.protein});

  Nutrition.fromJson(Map<String, dynamic> json) {
    calories = json['calories'];
    carbs = json['carbs'];
    fat = json['fat'];
    fiber = json['fiber'];
    protein = json['protein'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['calories'] = this.calories;
    data['carbs'] = this.carbs;
    data['fat'] = this.fat;
    data['fiber'] = this.fiber;
    data['protein'] = this.protein;
    return data;
  }
}
