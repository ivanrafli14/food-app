import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFE36F30),
        title: Obx(() {
          final meal = controller.mealArgument.value.meals?.first;
          return Text(
            meal?.strMeal ?? 'Detail View',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          );
        }),
      ),
      body: Obx(() {
        final meal = controller.mealArgument.value.meals?.first;

        if (meal == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final imageUrl = meal.strMealThumb ?? '';
        final ingredients = <String?>[
          meal.strIngredient1,
          meal.strIngredient2,
          meal.strIngredient3,
          meal.strIngredient4,
          meal.strIngredient5,
        ];
        final measures = <String?>[
          meal.strMeasure1,
          meal.strMeasure2,
          meal.strMeasure3,
          meal.strMeasure4,
          meal.strMeasure5,
        ];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar Makanan
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 220,
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.broken_image,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Judul Ingredients
              const Text(
                'Ingredients',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE36F30),
                ),
              ),
              const SizedBox(height: 8),
              const Divider(thickness: 2, color: Color(0xFFE36F30)),
              const SizedBox(height: 8),

              // List Ingredients
              ...List.generate(ingredients.length, (index) {
                final ingredient = ingredients[index]?.trim();
                final measure = measures[index]?.trim();

                if (ingredient == null || ingredient.isEmpty)
                  return const SizedBox.shrink();

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text(ingredient), Text(measure ?? '')],
                  ),
                );
              }),

              const SizedBox(height: 24),

              // Judul Instruction
              const Text(
                'Instructions',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE36F30),
                ),
              ),
              const SizedBox(height: 8),
              const Divider(thickness: 2, color: Color(0xFFE36F30)),
              const SizedBox(height: 8),

              // Instruksi
              Text(
                meal.strInstructions ?? 'No instructions available.',
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      }),
    );
  }
}
