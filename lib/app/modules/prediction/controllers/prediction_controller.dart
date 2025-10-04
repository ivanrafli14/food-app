import 'dart:developer';
import 'dart:io';
import 'package:food_app/app/data/dto/meals_response.dart';
import 'package:food_app/app/data/dto/nutrition_response.dart';
import 'package:food_app/app/routes/app_pages.dart';
import 'package:food_app/app/services/api_service.dart';
import 'package:food_app/app/services/gemini_service.dart';
import 'package:food_app/app/services/image_classification_service.dart';
import 'package:food_app/app/utils/image_tensor_utils.dart';
import 'package:image/image.dart' as img;
import 'package:food_app/app/services/firebase_ml_service.dart';
import 'package:get/get.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class PredictionController extends GetxController {
  //TODO: Implement PredictionController

  final ImageClassificationService _imageClassificationService =
      ImageClassificationService();
  final ApiService _apiService = ApiService();
  final GeminiService _geminiService = GeminiService();

  var imagePath = ''.obs;
  var predictionLabel = ''.obs;
  var confidenceScore = 0.0.obs;
  var mealsResponse = MealsResponse().obs;
  var nutritionResponse = NutritionResponse().obs;
  var isLoading = false.obs;

  @override
  void onInit() async {
    super.onInit();
    isLoading.value = true;
    final args = Get.arguments;

    imagePath.value = args['imagePath'];

    await analyzeImage();
    await fetchMeals();
    await generateNutritionInfo();
    isLoading.value = false;
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> analyzeImage() async {
    await _imageClassificationService.initHelper();
    final prediction = await _imageClassificationService.analyzeImage(
      imagePath.value,
    );
    // Cari entry dengan value tertinggi
    final topEntry = prediction.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    );

    predictionLabel.value = topEntry.key;
    confidenceScore.value = topEntry.value;
    confidenceScore.value = (confidenceScore.value * 100).toPrecision(2);
  }

  Future<void> fetchMeals() async {
    try {
      final response = await _apiService.getMeals(predictionLabel.value);
      mealsResponse.value = response;
    } catch (e) {
      log('Error fetching meals: $e');
    }
  }

  Future<void> generateNutritionInfo() async {
    try {
      final nutritionInfo = await _geminiService.generateNutritionInfo(
        predictionLabel.value,
      );

      nutritionResponse.value = nutritionInfo;
      log('Nutrition info generated successfully: $nutritionInfo');
    } catch (e) {
      log('Error generating nutrition info: $e');
    }
  }

  void navigateToDetail() {
    Get.toNamed(Routes.DETAIL, arguments: {'meal': mealsResponse.value});
  }
}
