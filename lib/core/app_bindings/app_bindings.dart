import 'package:core_kit/core_kit.dart';
import 'package:get/get.dart';
import 'package:setoapp/screen/onboarding_screen/controller/onboarding_controller.dart';
import 'package:setoapp/screen/splash_screen/controller/splash_screen_controller.dart';

import '../../service/connectivity_services/connectivity_services.dart';

class AppInitialBindings extends Bindings {
  @override
  void dependencies() {
    //! Connectivity Service
    Get.lazyPut<ConnectivityService>(() {
      AppLogger.debug('Registering ConnectivityService');
      return ConnectivityService();
    }, fenix: true);

    //!Splash Controller
    Get.lazyPut<SplashScreenController>(() {
      AppLogger.debug("Splash Screen Called");
      return SplashScreenController();
    }, fenix: true);

    //! Onboarding Controller
    Get.lazyPut<OnboardingController>(() {
      AppLogger.debug("Onboarding Screen Called");
      return OnboardingController();
    }, fenix: true);
  }
}
