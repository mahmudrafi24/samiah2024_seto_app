import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:setoapp/gen/assets.gen.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        isCenterTitle: true,
        title: "Login",
        titleColor: AppColor.accentColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              54.height,
              Center(child: CommonImage(src: Assets.images.authLogo.path)),
              32.height,
              Center(
                child: CommonText(
                  text: "Join the Community",
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                  textColor: AppColor.accentColor,
                ),
              ),
              40.height,
              CommonText(
                text: "Email Address",
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                textColor: AppColor.primaryTextColor,
              ),
              12.height,
              CommonTextField(
                validationType: ValidationType.notRequired,
                hintText: "e.g. name@example.com",
              ),
              16.height,
              CommonText(
                text: "Email Address",
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                textColor: AppColor.primaryTextColor,
              ),
              12.height,
              CommonTextField(
                validationType: ValidationType.validatePassword,
                hintText: "Enter you password here...",
              ),
              08.height,
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {},
                  child: CommonText(
                    text: "Forogt Password",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    textColor: AppColor.accentColor,
                  ),
                ),
              ),
              31.height,
              CommonButton(
                buttonWidth: double.infinity,
                gradient: AppColor.buttonColor,
                onTap: () {},
                titleText: 'Login',
                suffix: CommonImage(src: Assets.icons.arrowRightIcon),
              ),
              32.height,
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Container(
                    width: 165.w,
                    height: 1.2,
                    decoration: BoxDecoration(color: AppColor.dividerGrey),
                  ),

                  CommonText(
                    text: "OR",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    textColor: AppColor.primaryTextColor,
                  ),

                  Container(
                    width: 165.w,
                    height: 1.2,
                    decoration: BoxDecoration(color: AppColor.dividerGrey),
                  ),
                ],
              ),
              32.height,
              CommonButton(
                buttonWidth: double.infinity,
                titleText: "Continue with Google",
                borderColor: AppColor.accentColor,
                buttonColor: AppColor.bgColor,
                titleColor: AppColor.primaryTextColor,
                prefix: CommonImage(src: Assets.icons.googleLogo),
              ),
              20.height,
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "New to Singapore Community Connect?",
                    style: TextStyle(
                      fontFamily: "GeneralSans",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryTextColor,
                    ),
                    children: [
                      TextSpan(
                        text: "Join Now",
                        style: TextStyle(
                          fontFamily: "GeneralSans",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColor.accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
