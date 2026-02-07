import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  bool  isSelected;
  Color  selectedIconColor;
  Color  unSelectedIconColor;
  Color  selectedColor;
  Color  unSelectedColor;
  Color  borderColor;
  String  title;
  IconData icon;
  TextStyle ? selectedTextStyle;
  TextStyle  ? unSelectedTextStyle;
  TabItem({super.key,required this.icon,required this.selectedIconColor, required this.unSelectedIconColor,required this.title,required this.selectedTextStyle, required this.unSelectedTextStyle,  required this.isSelected, required this.selectedColor, required this.unSelectedColor, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.h*0.02
      ),
      padding: EdgeInsets.symmetric(
        horizontal: context.w*0.04,
        vertical: context.h*0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected ?  selectedColor : unSelectedColor ,
        border: Border.all(
          color: isSelected ?  AppColors.transparentColor : borderColor ,
          width : 1
        )
      ),
       child: Row(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Icon(
            icon,
            size: 24,
            color: isSelected ? selectedIconColor : unSelectedIconColor
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: isSelected
                ? selectedTextStyle
                : unSelectedTextStyle,
          ),
        ],
      ),
    );
  }
}