import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.lightBlueColor,
      colorScheme: ColorScheme.light(
          primary: AppColors.darkBlueColor,
          
          
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor:AppColors.whiteColor,
      selectedItemColor:  AppColors.darkBlueColor,
      unselectedItemColor: AppColors.greyColor, 
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.darkBlueColor,
      foregroundColor: AppColors.whiteColor,
    ),
  
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF000F30), 
    colorScheme: ColorScheme.dark(

    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.navyColor, 
      selectedItemColor: AppColors.blueColor,
      unselectedItemColor: AppColors.greyColor,
      type: BottomNavigationBarType.fixed,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.blueColor,
      foregroundColor: AppColors.whiteColor,
    ),
  );
}