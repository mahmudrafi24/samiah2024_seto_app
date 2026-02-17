import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_route/app_route.dart';
import '../../screen/erro_screen.dart/error_screen.dart';
import '../connectivity_services/connectivity_services.dart';

class InternetCheckMiddleWare extends GetMiddleware {
  ConnectivityService get connectivityService =>
      Get.find<ConnectivityService>();

  @override
  RouteSettings? redirect(String? route) {
    if (connectivityService.connectionStatus.contains(
      ConnectivityResult.none,
    )) {
      // Store the current route for navigation back when internet is restored
      connectivityService.setPreviousRoute(route ?? AppRoute.splashScreen);
      return RouteSettings(
        name: AppRoute.errorScreen,
        arguments: {'previousRoute': route},
      );
    }
    return super.redirect(route);
  }

  @override
  GetPage? onPageCalled(GetPage? page) {
    if (connectivityService.connectionStatus.contains(
      ConnectivityResult.none,
    )) {
      // Store the current route for navigation back when internet is restored
      connectivityService.setPreviousRoute(page?.name ?? AppRoute.splashScreen);
      return GetPage(
        name: AppRoute.errorScreen,
        page: () => const ErrorScreen(),
        arguments: {'previousRoute': page?.name},
      );
    }
    return super.onPageCalled(page);
  }

  @override
  GetPageBuilder? onPageBuildStart(GetPageBuilder? page) {
    if (connectivityService.connectionStatus.contains(
      ConnectivityResult.none,
    )) {
      return () => const ErrorScreen();
    }
    return super.onPageBuildStart(page);
  }
}
