import 'package:easy_localization/easy_localization.dart';
import 'package:evently/AddEvent/add_event.dart';
import 'package:evently/Screens/home_screen.dart';
import 'package:evently/Screens/onBoarding_screen.dart';
import 'package:evently/Screens/set_up_screen.dart';
import 'package:evently/auth/login/log_in.dart';
import 'package:evently/auth/login/sign_up.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'lib/assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AppThemeProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = context.watch<AppThemeProvider>();

    return MaterialApp(
      title: 'Evently',
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale, 
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.addEventRouteName,
      routes: {
        AppRoutes.HomeRouteName: (context) => HomeScreen(),
        AppRoutes.setUpRouteName: (context) => SetUpScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnboardingScreen(),
        AppRoutes.logInRouteName: (context) => LogInScreen(),
        AppRoutes.signUpRouteName: (context) => SignUpScreen(),
        AppRoutes.addEventRouteName: (context) => AddEvent(),
      },

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}
