import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

import '../../core/app_route/app_route.dart';
import 'controller/error_controller.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ErrorScreenController(),
      builder: (controller) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(
                  () => Icon(
                    controller.isInternetProblem.value
                        ? Icons.signal_wifi_off_outlined
                        : Icons.error_outline_rounded,
                    size: 100,
                  ),
                ),
                20.height,
                Obx(() => CommonText(text: controller.errorMessage.value)),
                Obx(
                  () => controller.isInternetProblem.value
                      ? Padding(
                          padding: EdgeInsets.all(10),
                          child: const CommonText(
                            text: "Check your internet connection",
                          ),
                        )
                      : const SizedBox(),
                ),
                30.height,

                CommonButton(
                  titleText: "Try again",
                  onTap: () async {
                    await Get.offAllNamed(AppRoute.splashScreen);
                  },
                  buttonHeight: 55.h,
                  titleColor: AppColor.bgColor,
                  buttonWidth: 150.w,
                  buttonColor: AppColor.accentColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
