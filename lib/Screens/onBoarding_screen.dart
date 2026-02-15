import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/onBoardData.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final textTheme = theme.textTheme;

    final bool isDarkMode = context.readTheme.isDarkMode();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: PageView.builder(
        controller: _pageController,
        itemCount: onboardingPages.length,

        onPageChanged: (index) {
          setState(() {
            currentPage = index;
          });
        },

        itemBuilder: (context, index) {
          final page = onboardingPages[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [
                    currentPage > 0
                        ? IconButton.filled(
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(
                                    milliseconds: 300),
                                curve: Curves.ease,
                              );
                            },

                            style: IconButton.styleFrom(
                              backgroundColor: isDarkMode
                                  ? AppColors.navyColor
                                  : AppColors.whiteColor,

                              foregroundColor: isDarkMode
                                  ? AppColors.whiteColor
                                  : AppColors.darkBlueColor,

                              side: BorderSide(
                                color: isDarkMode
                                    ? AppColors.blueColor
                                    : AppColors.lightGreyColor,
                                width: 1,
                              ),
                            ),

                            icon:
                                const Icon(Icons.arrow_back),
                          )
                        : const SizedBox(width: 60),

                    isDarkMode
                        ? ColorFiltered(
                            colorFilter:
                                const ColorFilter.mode(
                              AppColors.blueColor,
                              BlendMode.srcIn,
                            ),
                            child:
                                Image.asset(AppAssets.title),
                          )
                        : Image.asset(AppAssets.title),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                            AppRoutes.HomeRouteName);
                      },

                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: context.h * 0.02,
                          horizontal: context.w * 0.02,
                        ),

                        backgroundColor: isDarkMode
                            ? AppColors.navyColor
                            : AppColors.whiteColor,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                        ),

                        side: BorderSide(
                          color: isDarkMode
                              ? AppColors.blueColor
                              : AppColors.lightGreyColor,
                          width: 1,
                        ),
                      ),

                      child: Text(
                        "skip".tr(),
                        style: textTheme.labelMedium,
                      ),
                    ),
                  ],
                ),

                isDarkMode
                    ? ColorFiltered(
                        colorFilter:
                            const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),

                        child: Image.asset(
                          page.image,
                          width: context.w * 0.9,
                          height: context.h * 0.42,
                          fit: BoxFit.fill,
                        ),
                      )
                    : Image.asset(
                        page.image,
                        width: context.w * 0.9,
                        height: context.h * 0.42,
                        fit: BoxFit.fill,
                      ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: List.generate(
                    onboardingPages.length,

                    (index) => AnimatedContainer(
                      duration:
                          const Duration(milliseconds: 300),

                      margin: const EdgeInsets.symmetric(
                          horizontal: 4),

                      width:
                          currentPage == index ? 20 : 8,

                      height: 8,

                      decoration: BoxDecoration(
                        color: currentPage == index
                            ? isDarkMode ? AppColors.blueColor :  AppColors.darkBlueColor
                            : isDarkMode ? AppColors.whiteColor : AppColors.greyColor,

                        borderRadius:
                            BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),

                Text(
                  page.title.tr(),
                  textAlign: TextAlign.center,
                  style: textTheme.titleLarge,
                ),

                Text(
                  page.description.tr(),
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),

                elevatedButton(text:"next".tr(), onPressed: (){
                  if (currentPage ==
                        onboardingPages.length - 1) {
                      Navigator.of(context).pushNamed(
                          AppRoutes.logInRouteName);
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(
                            milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                })
              ],
            ),
          );
        },
      ),
    );
  }
}
