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
    fillColor: AppColor.secondaryColor.withValues(alpha: 0.08),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.secondaryColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.accentColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColor.secondaryColor),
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
    style: ElevatedButton.styleFrom(
      minimumSize: Size(100, 48),
      backgroundColor: AppColor.accentColor,
      foregroundColor: AppColor.bgColor,
      textStyle: TextStyle(
        fontFamily: "GeneralSans",
        color: AppColor.bgColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        side: BorderSide(width: 1, color: Colors.transparent),
        borderRadius: BorderRadius.circular(08),
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      overlayColor: WidgetStatePropertyAll(AppColor.transparent),
      mouseCursor: WidgetStatePropertyAll(MouseCursor.defer),
    ),
  ),
);
