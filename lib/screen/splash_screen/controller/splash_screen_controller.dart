import 'package:get/get.dart';
import 'package:setoapp/core/app_route/app_route.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(Duration(milliseconds: 1500), () {
      Get.toNamed(AppRoute.onboardingScreen);
    });
  }
}
