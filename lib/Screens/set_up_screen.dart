import 'package:easy_localization/easy_localization.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/app_styles.dart';
import 'package:evently/utities/conext_extentions.dart';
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
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color themeSelectedBg = isDarkMode ? AppColors.blueColor : AppColors.darkBlueColor;
    final Color themeUnSelectedBg = isDarkMode ? AppColors.navyColor : AppColors.whiteColor;
    final Color themeSelectedIconColor = AppColors.whiteColor;
    final Color themeUnSelectedIconColor = isDarkMode ? AppColors.whiteColor : AppColors.darkBlueColor;
    final Color langSelectedBg = isDarkMode ? AppColors.blueColor : AppColors.darkBlueColor;
    final Color langUnSelectedBg = isDarkMode ? AppColors.navyColor : AppColors.whiteColor;
    final Color langSelectedTextColor = AppColors.whiteColor;
    final Color langUnSelectedTextColor = isDarkMode ? AppColors.whiteColor : AppColors.darkBlueColor;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, // ✅ from theme
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: context.w * 0.04),
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(AppAssets.title),
              Image.asset(
                AppAssets.setUp,
                width: context.w * 0.9,
                height: context.h * 0.42,
                fit: BoxFit.fill,
              ),
              Text(
                "Personalize Your Experience",
                style: AppStyles.bold20Text(context),
                textAlign: TextAlign.center,
              ),
              Text(
                "Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.",
                style: AppStyles.med16Text(context),
                textAlign: TextAlign.center,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Language", style: AppStyles.bold18Text(context)),

                  ToggleButton(
                    isLeftSelected: context.locale.languageCode == "en",
                    onLeftTap: () async => await context.setLocale(const Locale("en")),
                    onRightTap: () async => await context.setLocale(const Locale("ar")),

                    selectedBgColor: langSelectedBg,
                    unSelectedBgColor: langUnSelectedBg,
                    borderColor: isDarkMode ? AppColors.lightNavyColor : AppColors.lightGreyColor,

                    leftSelectedChild: Text(
                      "English",
                      style: TextStyle(
                        color: langSelectedTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    leftUnSelectedChild: Text(
                      "English",
                      style: TextStyle(
                        color: langUnSelectedTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    rightSelectedChild: Text(
                      "Arabic",
                      style: TextStyle(
                        color: langSelectedTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    rightUnSelectedChild: Text(
                      "Arabic",
                      style: TextStyle(
                        color: langUnSelectedTextColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Theme", style: AppStyles.bold18Text(context)),
                  ToggleButton(
                    isLeftSelected: themeProvider.appTheme == ThemeMode.light,
                    onLeftTap: () => context.read<AppThemeProvider>().changeTheme(ThemeMode.light),
                    onRightTap: () => context.read<AppThemeProvider>().changeTheme(ThemeMode.dark),

                    selectedBgColor: themeSelectedBg,
                    unSelectedBgColor: themeUnSelectedBg,
                    borderColor: isDarkMode ? AppColors.lightNavyColor : AppColors.lightGreyColor,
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

              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.onBoardingRouteName);
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: context.h * 0.04),
                  backgroundColor: isDarkMode ? AppColors.blueColor : AppColors.darkBlueColor,
                  foregroundColor: AppColors.whiteColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  "Let's Start",
                  style: AppStyles.bold20ButtonText(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
