import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/settings_item.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: context.h * 0.04,
          horizontal: context.w * 0.04,
        ),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: context.h * 0.02,
            children: [
              ClipOval(child: Image.asset(AppAssets.profile)),

              Text(
                "user_name".tr(),
                style: textTheme.titleLarge,
              ),

              Text(
                "user_email".tr(),
                style: textTheme.bodyMedium,
              ),

              SettingsItem(
                setting: "dark_mode".tr(),
                item: Switch(
                  value: isDark,

                  activeTrackColor: AppColors.blueColor,
                  inactiveTrackColor: AppColors.greyColor,

                  thumbColor:
                      WidgetStateProperty.all(AppColors.whiteColor),

                  hoverColor: AppColors.transparentColor,

                  trackOutlineColor:
                      WidgetStateProperty.all(AppColors.transparentColor),

                  onChanged: (newVal) {
                    context.readTheme.changeTheme(
                      newVal ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                ),
              ),

              SettingsItem(
                setting: "language".tr(),
                item: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: context.locale.languageCode,

                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: isDark
                          ? AppColors.whiteColor
                          : AppColors.darkBlueColor,
                    ),

                    borderRadius: BorderRadius.circular(12),

                    style: textTheme.bodyMedium,

                    items: [
                      DropdownMenuItem(
                        value: "en",
                        child: Text("English".tr(), style: TextStyle(color: AppColors.blackColor),),
                      ),
                      DropdownMenuItem(
                        value: "ar",
                        child: Text("Arabic".tr(), style: TextStyle(color: AppColors.blackColor)),
                      ),
                    ],

                    onChanged: (value) async {
                      if (value == null) return;
                      await context.setLocale(Locale(value));
                    },
                  ),
                ),
              ),

              SettingsItem(
                setting: "logout".tr(),
                item: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),

                  onPressed: () {},

                  icon: const Icon(
                    Icons.logout,
                    color: AppColors.redColor,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
