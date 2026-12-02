import 'package:flutter/material.dart';
import 'package:movie_app/core/global/theme/app_color/app_color_dark.dart';

ThemeData getThemeDataDark(){
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColorDark.primaryColor,
    scaffoldBackgroundColor: AppColorDark.scaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      color: AppColorDark.appBarBackgroundColor,
      elevation: 0.0,
      iconTheme: IconThemeData(color: AppColorDark.appBarIconColor),
      titleTextStyle: TextStyle(
        color: AppColorDark.appBarTitleTextColor,
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}