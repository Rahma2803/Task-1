
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_assets.dart';

class Onboarding {
  final String image;
  final String title;
  final String description;

  Onboarding({
    required this.image,
    required this.title,
    required this.description,
  });
}
final List<Onboarding> onboardingPages = [
  Onboarding(
    image: AppAssets.onBoard1,
    title: 'onboard_1_title'.tr(),
    description: 'onboard_1_desc'.tr(),
  ),

  Onboarding(
    image: AppAssets.onBoard2,
    title: 'onboard_2_title'.tr(),
    description: 'onboard_2_desc'.tr(),
  ),

  Onboarding(
    image: AppAssets.onBoard3,
    title: 'onboard_3_title'.tr(),
    description: 'onboard_3_desc'.tr(),
  ),
];
