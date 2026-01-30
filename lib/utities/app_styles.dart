import 'package:evently/utities/app_colors.dart';
import 'package:flutter/material.dart';

class AppStyles {
  static TextStyle bold20Text(BuildContext context) => TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.blackColor,
  );
  static TextStyle bold18Text(BuildContext context) => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.darkBlueColor,
  );
  static TextStyle med16Text(BuildContext context) => TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.darkGreyColor,
  );
  static TextStyle bold20ButtonText(BuildContext context) => TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color:AppColors.whiteColor,
  );
  static TextStyle med14ButtonText(BuildContext context) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.darkBlueColor,
  );
  static TextStyle bold14ButtonText(BuildContext context) => TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.darkBlueColor,
  );
}