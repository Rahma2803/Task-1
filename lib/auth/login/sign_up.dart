import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/social_media_elevated_button.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        title:isDarkMode
                  ? ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        AppColors.blueColor,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(AppAssets.title),
                    )
                  : Image.asset(AppAssets.title),
        centerTitle: true,
        leading: null,
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: context.h*0.04, horizontal: context.w*0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.h*0.03,
          children: [
             Text("create_your_account".tr(),style: textTheme.headlineLarge,),
             CustomTextField(
              filled: isDarkMode ? false :true,
              fillColor: AppColors.whiteColor,
              text: "enter_your_name".tr(),
              prefix: Icon(Icons.person_outline_rounded, size: 24, color: AppColors.greyColor,),
              ),
             CustomTextField(
              filled: isDarkMode ? false :true,
              fillColor: AppColors.whiteColor,
              text: "enter_your_email".tr(),
              prefix: Icon(Icons.mail_outline_rounded, size: 24, color: AppColors.greyColor,),
              ),
             CustomTextField(
              filled: isDarkMode ? false :true,
              fillColor: AppColors.whiteColor,
              text: "enter_your_password".tr(),
              prefix: Icon(Icons.lock_outline_rounded, size: 24, color: AppColors.greyColor,),
              suffix: Icon(Icons.remove_red_eye_outlined, size: 24, color: AppColors.greyColor,),
              ),
              CustomTextField(
              filled: isDarkMode ? false :true,
              fillColor: AppColors.whiteColor,
              text: "confirm_your_password".tr(),
              prefix: Icon(Icons.lock_outline_rounded, size: 24, color: AppColors.greyColor,),
              suffix: Icon(Icons.remove_red_eye_outlined, size: 24, color: AppColors.greyColor,),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      
                    },
                    style: TextButton.styleFrom(
                        textStyle: const TextStyle(
                          decoration: TextDecoration.underline, 
                        ),
                      ),
                    child: Text("forget_password_?".tr(),
                    style: textTheme.labelMedium?.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: context.isDarkMode
                          ? AppColors.blueColor
                          : AppColors.darkBlueColor,
                      decorationThickness: 3,
                      ),
                    ),     
                  ),
                ],
              ),
             elevatedButton(text: "signup".tr(), onPressed:(){}),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Aready_have_an_account_?".tr(),style: textTheme.bodyMedium,),
                TextButton(
                onPressed: () {
                   Navigator.of(context).pushNamed(AppRoutes.logInRouteName);
                },
                child: Text("log_in".tr(),style: textTheme.labelMedium?.copyWith(decoration: TextDecoration.underline)),
               ),
              ],
             ),
             SocialMediaelevatedButton(text: "sign_uo_with_google".tr(), onPressed: (){})
          ],
        )
      )
    );
  }
}