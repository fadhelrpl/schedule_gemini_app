import 'package:get/get.dart';

class SplashController extends GetxController {
  Future<void> initialize() async {
    await Future.delayed(Duration(seconds: 2));
    Get.offNamed('/home');
  }
}