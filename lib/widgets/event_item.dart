import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    return Container(
      margin: EdgeInsets.symmetric(horizontal: context.w*0.02),
      height: context.h*0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(
            AppAssets.bdLight,
          ),
        ),

        border: Border.all(
          color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.01),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppColors.navyColor : AppColors.lightBlueColor,
                border: Border.all(
                  color: isDark ? AppColors.blueColor : AppColors.transparentColor, 
                  width: 1,
                ),
              ),
              child: Text("21 Jan", style: textTheme.labelMedium,),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.012),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppColors.navyColor : AppColors.lightBlueColor,
                border: Border.all(
                  color: isDark ? AppColors.blueColor : AppColors.transparentColor, 
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("This is a Birthday Party", style: textTheme.titleSmall,),
                  IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.favorite_rounded),
                    color: isDark ? AppColors.blueColor :  AppColors.darkBlueColor,
                    iconSize: 30,
                    padding: EdgeInsets.zero, 
                    constraints: const BoxConstraints(),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}