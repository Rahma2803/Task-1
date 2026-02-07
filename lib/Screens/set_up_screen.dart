import 'package:easy_localization/easy_localization.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/toogle_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SetUpScreen extends StatefulWidget {
  const SetUpScreen({super.key});

  @override
  State<SetUpScreen> createState() => _SetUpScreenState();
}

class _SetUpScreenState extends State<SetUpScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<AppThemeProvider>();
    final bool isDarkMode = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;

    final Color themeSelectedBg =
        isDarkMode ? AppColors.blueColor : AppColors.darkBlueColor;

    final Color themeUnSelectedBg =
        isDarkMode ? AppColors.navyColor : AppColors.whiteColor;

    final Color themeSelectedIconColor = AppColors.whiteColor;

    final Color themeUnSelectedIconColor =
        isDarkMode ? AppColors.whiteColor : AppColors.darkBlueColor;

    final Color langSelectedBg =
        isDarkMode ? AppColors.blueColor : AppColors.darkBlueColor;

    final Color langUnSelectedBg =
        isDarkMode ? AppColors.navyColor : AppColors.whiteColor;

    final Color langSelectedTextColor = AppColors.whiteColor;

    final Color langUnSelectedTextColor =
        isDarkMode ? AppColors.whiteColor : AppColors.darkBlueColor;

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: Container(
          padding:
              EdgeInsets.symmetric(horizontal: context.w * 0.04),
          width: double.infinity,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              // Logo
              isDarkMode
                  ? ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        AppColors.blueColor,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(AppAssets.title),
                    )
                  : Image.asset(AppAssets.title),

              // Image
              isDarkMode
                  ? ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        AppAssets.setUp,
                        width: context.w * 0.9,
                        height: context.h * 0.42,
                        fit: BoxFit.fill,
                      ),
                    )
                  : Image.asset(
                      AppAssets.setUp,
                      width: context.w * 0.9,
                      height: context.h * 0.42,
                      fit: BoxFit.fill,
                    ),

              // Title
              Text(
                "personalize_title".tr(), // ✅
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),

              // Description
              Text(
                "personalize_desc".tr(), 
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),

              // Language Row
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    "language".tr(), 
                    style: textTheme.titleMedium,
                  ),

                  ToggleButton(
                    isLeftSelected:
                        context.locale.languageCode == "en",

                    onLeftTap: () async =>
                        await context.setLocale(
                            const Locale("en")),

                    onRightTap: () async =>
                        await context.setLocale(
                            const Locale("ar")),

                    selectedBgColor: langSelectedBg,
                    unSelectedBgColor: langUnSelectedBg,

                    borderColor: isDarkMode
                        ? AppColors.lightNavyColor
                        : AppColors.lightGreyColor,

                    leftSelectedChild: Text(
                      "English".tr(), 
                      style: textTheme.labelMedium?.copyWith(
                        color: langSelectedTextColor,
                      ),
                    ),

                    leftUnSelectedChild: Text(
                      "English".tr(), 
                      style: textTheme.labelMedium?.copyWith(
                        color: langUnSelectedTextColor,
                      ),
                    ),

                    rightSelectedChild: Text(
                      "Arabic".tr(), 
                      style: textTheme.labelMedium?.copyWith(
                        color: langSelectedTextColor,
                      ),
                    ),

                    rightUnSelectedChild: Text(
                      "Arabic".tr(), 
                      style: textTheme.labelMedium?.copyWith(
                        color: langUnSelectedTextColor,
                      ),
                    ),
                  ),
                ],
              ),

              // Theme Row
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    "theme".tr(), 
                    style: textTheme.titleMedium,
                  ),

                  ToggleButton(
                    isLeftSelected:
                        themeProvider.appTheme ==
                            ThemeMode.light,

                    onLeftTap: () =>
                        context.readTheme.changeTheme(
                            ThemeMode.light),

                    onRightTap: () =>
                        context.readTheme.changeTheme(
                            ThemeMode.dark),

                    selectedBgColor: themeSelectedBg,
                    unSelectedBgColor: themeUnSelectedBg,

                    borderColor: isDarkMode
                        ? AppColors.lightNavyColor
                        : AppColors.lightGreyColor,

                    leftSelectedChild: Icon(
                      Icons.sunny,
                      size: 24,
                      color: themeSelectedIconColor,
                    ),

                    leftUnSelectedChild: Icon(
                      Icons.wb_sunny_outlined,
                      size: 24,
                      color: themeUnSelectedIconColor,
                    ),

                    rightSelectedChild: Icon(
                      Icons.nightlight_round,
                      size: 24,
                      color: themeSelectedIconColor,
                    ),

                    rightUnSelectedChild: Icon(
                      Icons.nightlight_outlined,
                      size: 24,
                      color: themeUnSelectedIconColor,
                    ),
                  ),
                ],
              ),
              elevatedButton(text: "start".tr(), onPressed: () { Navigator.of(context).pushNamed(
            AppRoutes.onBoardingRouteName); }, ),
            ],
          ),
        ),
      ),
    );
  }
}



