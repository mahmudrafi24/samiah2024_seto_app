import 'package:get/get.dart';
import 'package:setoapp/screen/auth_screen/login_screen/login_screen.dart';
import 'package:setoapp/screen/erro_screen.dart/error_screen.dart';
import 'package:setoapp/screen/onboarding_screen/onboarding_screen.dart';
import 'package:setoapp/screen/splash_screen/splash_screen.dart';
import 'package:setoapp/service/internet_middlewere/internet_middlewerecheck.dart';

class AppRoute {
  AppRoute._();

  static const String initial = "";
  static const String errorScreen = "/errorScreen";
  static const String splashScreen = "/splashscreen";
  static const String loginScreen = "/loginScreen";
  static const String onboardingScreen = "/onboardingScreen";

  static final List<GetPage> routeFiles = [
    //! Error Screen Route
    GetPage(
      name: errorScreen,
      page: () => ErrorScreen(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),
    //!Splash Screen Route
    GetPage(
      name: splashScreen,
      page: () => SplashScreen(),
      transition: Transition.cupertino,
      transitionDuration: Duration(milliseconds: 300),
    ),

    //! Login Screen Route
    GetPage(
      name: loginScreen,
      page: () => LoginScreen(),
      transition: Transition.native,
      transitionDuration: Duration(milliseconds: 300),
      middlewares: [InternetCheckMiddleWare()],
    ),

    //! Onboarding Screen Controller
    GetPage(
      name: onboardingScreen,
      page: () => OnboardingScreen(),
      transition: Transition.native,
      transitionDuration: Duration(milliseconds: 300),
      middlewares: [InternetCheckMiddleWare()],
    ),
  ];
}
