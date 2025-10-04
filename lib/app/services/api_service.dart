import 'dart:developer';

import 'package:food_app/app/data/dto/meals_response.dart';
import 'package:get/get.dart';

class ApiService extends GetConnect {
  final stringUrl = 'https://www.themealdb.com/api/json/v1/1/search.php';

  Future<MealsResponse> getMeals(String query) async {
    query = query.trim();
    query = query.toLowerCase();
    String url = '$stringUrl?s=$query';
    final response = await get(url);

    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return MealsResponse.fromJson(response.body);
    }
  }
}
