import 'package:food_app/app/data/dto/meals_response.dart';
import 'package:get/get.dart';

class DetailController extends GetxController {
  //TODO: Implement DetailController
  var mealArgument = MealsResponse().obs;
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;

    mealArgument.value = args['meal'];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
