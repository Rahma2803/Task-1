import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class elevatedButton extends StatelessWidget {
  const elevatedButton({
    super.key,
    required this.text,
    required this.onPressed, 
  });
  final  Function()? onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    final bool isDark = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;
    return ElevatedButton(
      onPressed: () {
        onPressed!();
      
      },
    
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
            vertical: context.h * 0.03),
    
        backgroundColor: isDark
            ? AppColors.blueColor
            : AppColors.darkBlueColor,
    
        foregroundColor: AppColors.whiteColor,
    
        minimumSize:
            const Size(double.infinity, 50),
    
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    
      child: Text(
        text.tr(), 
        style: textTheme.labelLarge,
      ),
    );
  }
}