import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:setoapp/gen/assets.gen.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              24.height,
              Align(
                alignment: Alignment.centerRight,
                child: CommonText(
                  text: "Skip",
                  fontWeight: FontWeight.w500,
                  textColor: AppColor.secondaryTextColor,
                  fontSize: 18.sp,
                ),
              ),
              24.height,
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
                  textColor: AppColor.accentColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
