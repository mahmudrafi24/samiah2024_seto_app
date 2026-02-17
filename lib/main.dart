import 'package:core_kit/core_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:setoapp/gen/assets.gen.dart';
import 'package:setoapp/utils/app_themedata/app_themedata.dart';

import 'core/api_endpoints/api_endpoints.dart';
import 'core/app_bindings/app_bindings.dart';
import 'core/app_route/app_route.dart';
import 'widgets/app_deviceutils/app_deviceutils.dart';
import 'widgets/app_observer/app_observer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  //! Device Utils
  DeviceUtils.lockDevicePortrait();
  // Initialize platform channels with error handling

  runApp(const MyApp());
}

GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AppInitialBindings(),
      navigatorObservers: [NavigationObserver()],
      scaffoldMessengerKey: scaffoldMessengerKey,
      useInheritedMediaQuery: true,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 200),
      initialRoute: AppRoute.splashScreen,
      theme: appThemeData,
      getPages: AppRoute.routeFiles,
      builder: (context, child) {
        return CoreKit.init(
          navigatorKey: Get.key,
          back: () {
            Get.back();
          },
          // passwordObscureIcon: PasswordObscureIcon(show: , hide: hide),
          designSize: const Size(428, 926),
          imageBaseUrl: ApiEndpoints.imageUrl,
          backButton: SvgPicture.asset(Assets.icons.arrowLeftIcon),
          dioServiceConfig: DioServiceConfig(
            baseUrl: ApiEndpoints.baseUrl,
            refreshTokenEndpoint: ApiEndpoints.refreshToken,
            onLogout: () {
              // StorageService().removeTokens();
              Get.offAllNamed(AppRoute.splashScreen);
            },
            enableDebugLogs: kDebugMode,
          ),
          tokenProvider: TokenProvider(
            accessToken: () async => '',
            refreshToken: () async => '',
            updateTokens:
                (
                  data,
                ) async {}, // clearTokens: () => StorageService().removeTokens()
          ),
          child: child,
        );
      },
    );
  }
}
