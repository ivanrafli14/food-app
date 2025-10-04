import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/prediction_controller.dart';

class PredictionView extends GetView<PredictionController> {
  const PredictionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Result Page',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE36F30),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Gambar hasil upload
          Expanded(
            flex: 1,
            child: Obx(() {
              final imagePath = controller.imagePath.value;
              return ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.file(
                  File(imagePath),
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              );
            }),
          ),

          // Konten bawah
          Obx(() {
            if (controller.isLoading.value) {
              return Expanded(
                flex: 1,
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFFE36F30)),
                ),
              );
            }
            return Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Label dan Confidence
                      Obx(() {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.predictionLabel.value,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                              ),
                            ),
                            Text(
                              '${controller.confidenceScore.value}%',
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        );
                      }),

                      const SizedBox(height: 12),
                      const Divider(thickness: 2, color: Color(0xFFE36F30)),
                      const SizedBox(height: 12),

                      // Nutrition Fact Title
                      const Text(
                        'Nutrition Facts',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Nutrition info
                      Obx(() {
                        final nutrition =
                            controller.nutritionResponse.value.nutrition;
                        if (nutrition == null) {
                          return const Text(
                            'No nutrition information available',
                          );
                        }

                        Widget nutritionItem(String label, dynamic value) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [Text(label), Text('$value g')],
                            ),
                          );
                        }

                        return Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                nutritionItem('Calories', nutrition.calories),
                                nutritionItem('Carbs', nutrition.carbs),
                                nutritionItem('Fat', nutrition.fat),
                                nutritionItem('Fiber', nutrition.fiber),
                                nutritionItem('Protein', nutrition.protein),
                              ],
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 16),
                      const Text(
                        'Reference',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Divider(thickness: 2, color: Color(0xFFE36F30)),
                      const SizedBox(height: 8),

                      // Referensi dari MealDB
                      Obx(
                        () =>
                            controller.mealsResponse.value.meals?.isNotEmpty ==
                                true
                            ? Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      controller
                                              .mealsResponse
                                              .value
                                              .meals!
                                              .first
                                              .strMealThumb ??
                                          '',
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      controller.predictionLabel.value,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      controller.navigateToDetail();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE36F30),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text(
                                        'View Detail',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : const Text(
                                'No reference available',
                                style: TextStyle(color: Colors.grey),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
