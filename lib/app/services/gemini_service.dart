import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:food_app/app/data/dto/nutrition_response.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  late final GenerativeModel model;

  GeminiService() {
    model = GenerativeModel(
      apiKey: dotenv.env['GEMINI_API_KEY']!,
      model: 'gemini-2.0-flash',
      systemInstruction: Content.system(
        'Saya adalah suatu mesin yang mampu mengidentifikasi nutrisi atau kandungan gizi pada makanan layaknya uji laboratorium makanan. Hal yang bisa diidentifikasi adalah kalori, karbohidrat, lemak, serat, dan protein pada makanan. Satuan dari indikator tersebut berupa gram.',
      ),
      generationConfig: GenerationConfig(
        temperature: 0,
        responseMimeType: 'application/json',
        responseSchema: Schema(
          SchemaType.object,
          requiredProperties: ['nutrition'],
          properties: {
            'nutrition': Schema(
              SchemaType.object,
              requiredProperties: [
                'calories',
                'fat',
                'protein',
                'carbs',
                'fiber',
              ],
              properties: {
                'calories': Schema(SchemaType.number),
                'fat': Schema(SchemaType.number),
                'protein': Schema(SchemaType.number),
                'carbs': Schema(SchemaType.number),
                'fiber': Schema(SchemaType.number),
              },
            ),
          },
        ),
      ),
    );
  }

  Future<NutritionResponse> generateNutritionInfo(String foodName) async {
    final prompt = 'Nama makannya adalah $foodName';
    final content = [Content.text(prompt)];

    final response = await model.generateContent(content);

    final responseMessage = response.text ?? '{}';

    final Map<String, dynamic> jsonMap = jsonDecode(responseMessage);

    return NutritionResponse.fromJson(jsonMap);
  }
}
