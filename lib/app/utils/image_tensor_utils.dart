import 'dart:io';

import 'package:camera/camera.dart';
import 'package:food_app/app/utils/image_utils.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class ImageTensorUtils {
  List<List<List<List<int>>>> imageToInputTensor(
    String imagePath,
    List<int> inputShape,
  ) {
    final height = inputShape[1];
    final width = inputShape[2];
    final channels = inputShape[3];

    final imageFile = File(imagePath);
    final imageBytes = imageFile.readAsBytesSync();

    img.Image? imageInput = img.decodeImage(imageBytes);

    if (imageInput == null) {
      throw Exception('Failed to decode image from path: $imagePath');
    }

    img.Image resized = img.copyResize(
      imageInput,
      width: inputShape[1],
      height: inputShape[2],
    );

    return List.generate(
      1,
      (_) => List.generate(
        height,
        (y) => List.generate(width, (x) {
          final pixel = resized.getPixel(x, y);
          if (channels == 3) {
            return [pixel.r.toInt(), pixel.g.toInt(), pixel.b.toInt()];
          } else {
            return [pixel.r.toInt()];
          }
        }),
      ),
    );
  }
}
