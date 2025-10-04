import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Recognizer App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE36F30),
      ),
      body: Column(
        children: [
          // Gambar di tengah
          Expanded(
            child: Center(
              child: Obx(
                () => controller.croppedImagePath.value.isNotEmpty
                    ? Image.file(
                        File(controller.croppedImagePath.value),
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.contain,
                      )
                    : const Text('No image selected'),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Baris pertama: 2 tombol sejajar
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          controller.getImage(ImageSource.gallery);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE36F30),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Select Image'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          controller.getImage(ImageSource.camera);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE36F30),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Take Photo'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Baris kedua: tombol Analyze
                ElevatedButton(
                  onPressed: () {
                    controller.navigateToPrediction();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF1BC1B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Analyze'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
