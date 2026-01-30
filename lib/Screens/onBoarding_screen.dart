import 'package:evently/models.dart/onBoardData.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/app_styles.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, 
      body: Expanded(
        child: PageView.builder(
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                            currentPage > 0
                      ? IconButton.filled(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease,
                            );
                          },
                          icon: Icon(Icons.arrow_back,),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.whiteColor, 
                            foregroundColor: AppColors.darkBlueColor, 
                          ),
                        )
                      : const SizedBox(width: 60),
                      Image.asset(AppAssets.title),
                      ElevatedButton(
                          onPressed: () {
                                Navigator.of(context).pushNamed(AppRoutes.HomeRouteName);  
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: context.h*0.01),
                            backgroundColor: AppColors.whiteColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text("Skip",style: AppStyles.bold14ButtonText(context),),
                      )
                    ],
                  ),
                  Image.asset(
                    page.image,
                    width: context.w * 0.9,
                    height: context.h * 0.42,
                    fit: BoxFit.fill,
                  ),
                  // Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingPages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentPage == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? AppColors.darkBlueColor
                              : AppColors.greyColor, 
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: AppStyles.bold20Text(context), 
                  ),
                  Text(
                    page.description,
                    textAlign: TextAlign.center,
                    style: AppStyles.med16Text(context), 
                  ),
                  ElevatedButton(
                        onPressed: () {
                           if (currentPage == onboardingPages.length - 1) {
                              Navigator.of(context).pushNamed(AppRoutes.HomeRouteName);
                            } else {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.ease,);
                            }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: context.h*0.03),
                          backgroundColor: AppColors.darkBlueColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text("Next",style: AppStyles.bold20ButtonText(context),),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
