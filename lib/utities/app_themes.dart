import 'package:evently/utities/app_styles.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.lightBlueColor,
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
    textTheme: TextTheme(
        headlineLarge:AppStyles.bold24Text,
        // Titles
        titleLarge: AppStyles.bold20Text,
        titleMedium: AppStyles.bold18Text,
        titleSmall: AppStyles.bold16Text,

        // Body text
       bodyLarge: AppStyles.med16Text,
       bodyMedium: AppStyles.med14Text,

        // Buttons / labels
        labelLarge: AppStyles.bold20ButtonText,
        labelMedium: AppStyles.bold16ButtonText,
        labelSmall: AppStyles.bold14ButtonText,
      ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF000F30), 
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
    textTheme: TextTheme(
        headlineLarge:AppStyles.bold24Text.copyWith(color: AppColors.whiteColor), 
        // Titles
        titleLarge: AppStyles.bold20Text.copyWith(color: AppColors.whiteColor),
        titleMedium: AppStyles.bold18Text.copyWith(color: AppColors.whiteColor),
        titleSmall: AppStyles.bold16Text.copyWith(color: AppColors.whiteColor),

        // Body text
        bodyLarge: AppStyles.med16Text.copyWith(color: AppColors.lightGreyColor ),
        bodyMedium: AppStyles.med14Text.copyWith(color: AppColors.lightGreyColor ),
        // Buttons / labels
        labelLarge: AppStyles.bold20ButtonText,
        labelMedium: AppStyles.bold16ButtonText.copyWith(color: AppColors.blueColor),
        labelSmall: AppStyles.bold14ButtonText.copyWith(color: AppColors.whiteColor),
      ),
  );
}