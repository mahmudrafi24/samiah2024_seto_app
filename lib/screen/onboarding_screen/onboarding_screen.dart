import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:setoapp/core/app_route/app_route.dart';
import 'package:setoapp/gen/assets.gen.dart';
import 'package:setoapp/screen/onboarding_screen/controller/onboarding_controller.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final pageController = PageController();

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              24.height,
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Get.toNamed(AppRoute.loginScreen),
                  child: CommonText(
                    text: "Skip",
                    fontWeight: FontWeight.w500,
                    textColor: AppColor.secondaryTextColor,
                    fontSize: 18.sp,
                  ),
                ),
              ),

              24.height,
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) {
                    controller.onPageChange(index);
                  },
                  children: [
                    onboardContent01(),
                    onboardContent02(),
                    onboardContent03(),
                  ],
                ),
              ),
              20.height,
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return Container(
                      height: 10.h,
                      width: controller.currentIndex.value == index
                          ? 30.w
                          : 10.w,
                      margin: EdgeInsets.only(right: 8.w),
                      decoration: BoxDecoration(
                        gradient: controller.currentIndex.value == index
                            ? AppColor.linearGradientColor
                            : null,
                        color: controller.currentIndex.value == index
                            ? null
                            : AppColor.dividerGrey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  }),
                ),
              ),
              36.height,
              Obx(
                () => controller.currentIndex.value == 2
                    ? Column(
                        children: [
                          CommonButton(
                            buttonWidth: double.infinity,
                            titleText: "Sign Up",
                            gradient: AppColor.buttonColor,
                            suffix: CommonImage(
                              src: Assets.icons.arrowRightIcon,
                            ),
                            onTap: () {
                              Get.toNamed(AppRoute.loginScreen);
                            },
                          ),
                          16.height,
                          CommonButton(
                            buttonWidth: double.infinity,
                            titleText: "Login",
                            titleColor: AppColor.primaryTextColor,
                            suffix: CommonImage(
                              src: Assets.icons.arrowRightIcon,
                              imageColor: AppColor.primaryTextColor,
                            ),
                            buttonColor: AppColor.bgColor,
                            borderColor: AppColor.accentColor,
                            onTap: () {
                              Get.toNamed(AppRoute.loginScreen);
                            },
                          ),
                        ],
                      )
                    : CommonButton(
                        buttonWidth: double.infinity,
                        titleText: "Next",
                        gradient: AppColor.buttonColor,
                        suffix: CommonImage(src: Assets.icons.arrowRightIcon),
                        onTap: () {
                          pageController.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
              ),
              24.height,
            ],
          ),
        ),
      ),
    );
  }
}

Widget onboardContent01() => Column(
  children: [
    Container(
      height: 278.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.w),
        image: DecorationImage(
          image: AssetImage(Assets.images.onboardImage01.path),
          fit: BoxFit.fill,
        ),
      ),
    ),
    18.height,
    Center(
      child: CommonText(
        text: "Welcome",
        fontSize: 36.sp,
        fontWeight: FontWeight.w600,
        textColor: AppColor.headlineColor,
      ),
    ),
    16.height,
    Center(
      child: CommonText(
        text: "Everything you need to know to settle into Singapore life",
        textAlign: TextAlign.center,
        fontSize: 17.sp,
        fontWeight: FontWeight.w400,
        textColor: AppColor.secondaryTextColor,
        maxLines: 2,
      ),
    ),
  ],
);

Widget onboardContent02() => Column(
  children: [
    Container(
      height: 278.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.w),
        image: DecorationImage(
          image: AssetImage(Assets.images.onboardImage02.path),
          fit: BoxFit.fill,
        ),
      ),
    ),
    18.height,
    Center(
      child: CommonText(
        text: "Ask, Share & Connect",
        fontSize: 36.sp,
        fontWeight: FontWeight.w600,
        textColor: AppColor.headlineColor,
      ),
    ),
    16.height,
    Center(
      child: CommonText(
        text:
            "Join the conversation. From finding the best hawker stalls to navigating expat life, our community is here to help you settle in and thrive.",
        textAlign: TextAlign.center,
        fontSize: 17.sp,
        fontWeight: FontWeight.w400,
        textColor: AppColor.secondaryTextColor,
        maxLines: 3,
      ),
    ),
  ],
);

Widget onboardContent03() => Column(
  children: [
    Container(
      height: 278.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.w),
        image: DecorationImage(
          image: AssetImage(Assets.images.onboardImage03.path),
          fit: BoxFit.fill,
        ),
      ),
    ),
    18.height,
    Center(
      child: CommonText(
        text: "Let's Get Started",
        fontSize: 36.sp,
        fontWeight: FontWeight.w600,
        textColor: AppColor.headlineColor,
      ),
    ),
    16.height,
    Center(
      child: CommonText(
        text: "Join the conversation and discover Singapore",
        textAlign: TextAlign.center,
        fontSize: 17.sp,
        fontWeight: FontWeight.w400,
        textColor: AppColor.secondaryTextColor,
        maxLines: 2,
      ),
    ),
  ],
);
