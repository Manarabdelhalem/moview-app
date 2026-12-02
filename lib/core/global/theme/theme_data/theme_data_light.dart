import 'package:flutter/material.dart';
import 'package:movie_app/core/global/theme/app_color/app_color_light.dart';

ThemeData getThemeDataLight(){
  return ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColorLight.primaryColor,
    scaffoldBackgroundColor: AppColorLight.scaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      color: AppColorLight.appBarBackgroundColor,
      elevation: 0.0,
      iconTheme: IconThemeData(color: AppColorLight.appBarIconColor),
      titleTextStyle: TextStyle(
        color: AppColorLight.appBarTitleTextColor,
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
      ),
    ),
   textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor:WidgetStatePropertyAll(AppColorLight.appBarBackgroundColor)
    )
   ),
   floatingActionButtonTheme: FloatingActionButtonThemeData(
    foregroundColor: AppColorLight.appBarBackgroundColor

   ),
   textTheme: TextTheme(
   )
    
  );
}