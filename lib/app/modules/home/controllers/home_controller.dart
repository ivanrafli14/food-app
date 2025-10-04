import 'package:food_app/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  var selectedImagePath = ''.obs;
  var croppedImagePath = ''.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getImage(ImageSource imageSource) async {
    final pickedFile = await ImagePicker().pickImage(source: imageSource);
    if (pickedFile != null) {
      selectedImagePath.value = pickedFile.path;
      cropImage(pickedFile.path);
    } else {
      Get.snackbar('Error', 'No image selected');
    }
  }

  void cropImage(String imagePath) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imagePath,
      maxHeight: 512,
      maxWidth: 512,
    );

    if (croppedFile != null) {
      croppedImagePath.value = croppedFile.path;
    } else {
      Get.snackbar('Error', 'No image cropped');
    }
  }

  void navigateToPrediction() {
    if (croppedImagePath.value.isNotEmpty) {
      Get.toNamed(
        Routes.PREDICTION,
        arguments: {'imagePath': croppedImagePath.value},
      );
    } else {
      Get.snackbar('Error', 'Please select an image first');
    }
  }
}
