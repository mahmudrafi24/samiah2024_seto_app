import 'package:flutter/material.dart';
import 'package:setoapp/utils/app_color/app_color.dart';

ThemeData appThemeData = ThemeData(
  fontFamily: "GeneralSans",
  scaffoldBackgroundColor: AppColor.bgColor,

  dividerColor: AppColor.dividerGrey,
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColor.accentColor,
    onPrimary: Colors.white,
    secondary: AppColor.bgColor,
    onSecondary: Colors.black,
    error: AppColor.errorColor,
    onError: Colors.white,
    surface: AppColor.bgColor,
    onSurface: Colors.black,
  ),

  appBarTheme: AppBarTheme(backgroundColor: AppColor.bgColor),
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(
      color: AppColor.secondaryTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontStyle: FontStyle.normal,
    ),
    fillColor: AppColor.bgColor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.transparent),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.accentColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.transparent),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.errorColor),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.errorColor),
    ),
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: AppColor.bgColor,
    iconColor: AppColor.bgColor,
    shadowColor: AppColor.bgColor,
    surfaceTintColor: AppColor.bgColor,
    elevation: 0,
  ),
  buttonTheme: ButtonThemeData(
    hoverColor: AppColor.transparent,
    highlightColor: AppColor.transparent,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      overlayColor: WidgetStatePropertyAll(AppColor.transparent),
      mouseCursor: WidgetStatePropertyAll(MouseCursor.defer),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      overlayColor: WidgetStatePropertyAll(AppColor.transparent),
      mouseCursor: WidgetStatePropertyAll(MouseCursor.defer),
    ),
  ),

  // );
);


// ThemeData.light(useMaterial3: true).copyWith(
//   scaffoldBackgroundColor: AppColors.instance.white50,
//
//   dividerColor: AppColors.instance.transparent,
//
//   appBarTheme: AppBarTheme(backgroundColor: AppColors.instance.white50),
//   inputDecorationTheme: InputDecorationTheme(
//     border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppColors.instance.border)),
//     focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppColors.instance.border)),
//     enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppColors.instance.border)),
//     errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppColors.instance.error)),
//     focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppColors.instance.error)),
//   ),
//   popupMenuTheme: PopupMenuThemeData(
//     color: AppColors.instance.white50,
//     iconColor: AppColors.instance.white50,
//     shadowColor: AppColors.instance.white50,
//     surfaceTintColor: AppColors.instance.white50,
//     elevation: 0,
//   ),
//   buttonTheme: ButtonThemeData(hoverColor: AppColors.instance.transparent, highlightColor: AppColors.instance.transparent),
//   elevatedButtonTheme: ElevatedButtonThemeData(style: ButtonStyle(overlayColor: WidgetStatePropertyAll(AppColors.instance.transparent), mouseCursor: WidgetStatePropertyAll(MouseCursor.defer))),
//   textButtonTheme: TextButtonThemeData(style: ButtonStyle(overlayColor: WidgetStatePropertyAll(AppColors.instance.transparent), mouseCursor: WidgetStatePropertyAll(MouseCursor.defer))),
// );