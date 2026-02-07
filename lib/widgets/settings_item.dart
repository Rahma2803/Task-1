import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class SettingsItem extends StatelessWidget {
  final String setting; 
  final Widget item; 

  const SettingsItem({
    super.key,
    required this.setting,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: context.h * 0.02,
        horizontal: context.w * 0.04,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        color: isDark
            ? AppColors.navyColor
            : AppColors.whiteColor,

        border: Border.all(
          width: 2,

          color: isDark
              ? AppColors.lightNavyColor
              : AppColors.lightGreyColor,
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            setting,
            style: textTheme.titleSmall
            ),
          item,
        ],
      ),
    );
  }
}
