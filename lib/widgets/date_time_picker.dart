import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';


class DateTimePicker extends StatelessWidget {
  String title;
  String buttonTitle;
  IconData icon;
  Function? onPressed;
  DateTimePicker({ super.key, required this.title, required this.icon,required this.buttonTitle, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
         Icon(icon,size: 30, color: isDark ? AppColors.blueColor : AppColors.darkBlueColor,),
         SizedBox(width: context.w*0.01,),
         Text(title,style: textTheme.titleSmall,),
         Spacer(),
         TextButton(
          onPressed: () {
             onPressed!();
          },
          child: Text(buttonTitle,style: textTheme.labelMedium,),
         )
    ],);
  }
}