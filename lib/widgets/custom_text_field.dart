import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  bool ? filled;
  Color ? fillColor;
  Widget ? prefix;
  Widget ? suffix;
  String text;
  int maxLines;
  bool obsecureText;
  TextInputType keyBoardType;
  TextEditingController? controller;
  void Function(String?)? onChanging;
  String? Function(String?)? onValidtator;
  CustomTextField({super.key,this.keyBoardType = TextInputType.text,this.obsecureText=false,this.controller,this.onChanging,this.onValidtator, this.fillColor,this.filled,this.prefix,this.suffix,required this.text, this.maxLines=1});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;
    return TextFormField(
      controller: controller,
      keyboardType: keyBoardType,
      onChanged: onChanging,
      validator: onValidtator,
      maxLines: maxLines,
      obscureText : obsecureText,
      decoration: InputDecoration( 
        contentPadding: EdgeInsets.symmetric(
          vertical: context.h*0.02,
          horizontal: context.w*0.02
        ),
        enabledBorder: buildDecorationBorder(borderColor: isDarkMode ? AppColors.blueColor : AppColors.lightGreyColor),
        focusedBorder: buildDecorationBorder(borderColor:  isDarkMode ? AppColors.blueColor : AppColors.lightGreyColor),
        errorBorder: buildDecorationBorder(borderColor: AppColors.redColor ),
        focusedErrorBorder: buildDecorationBorder(borderColor: AppColors.redColor ),
        filled: filled,
        fillColor: fillColor,
        prefixIcon: prefix,
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: context.w*0.04),
          child: suffix,
        ),
        hintText: text.tr(),
        hintStyle: textTheme.bodyMedium,
      ),
      
    );
  }

  OutlineInputBorder buildDecorationBorder({required borderColor}){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: borderColor,
          width: 1
        )
    );
  }
}