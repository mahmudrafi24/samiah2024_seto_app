import 'package:core_kit/image/common_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:setoapp/gen/assets.gen.dart';
import 'package:setoapp/screen/splash_screen/controller/splash_screen_controller.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SplashScreenController>();
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      body: Center(child: CommonImage(src: Assets.images.splashLogo.path)),
    );
  }
}
