import 'package:easy_localization/easy_localization.dart';
import 'package:evently/AddEvent/add_event.dart';
import 'package:evently/Screens/event_details.dart';
import 'package:evently/Screens/home_screen.dart';
import 'package:evently/Screens/onBoarding_screen.dart';
import 'package:evently/Screens/set_up_screen.dart';
import 'package:evently/Screens/update_event.dart';
import 'package:evently/auth/login/log_in.dart';
import 'package:evently/auth/login/sign_up.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/providers/app_theme_provider.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/app_themes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  //await FirebaseFirestore.instance.disableNetwork();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'lib/assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AppThemeProvider()),
          ChangeNotifierProvider(create: (_) => EventListProvider()),
          ChangeNotifierProvider(create: (_) => UserProvider()),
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
      initialRoute: AppRoutes.setUpRouteName,
      routes: {
        AppRoutes.HomeRouteName: (context) => HomeScreen(),
        AppRoutes.setUpRouteName: (context) => SetUpScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnboardingScreen(),
        AppRoutes.logInRouteName: (context) => LogInScreen(),
        AppRoutes.signUpRouteName: (context) => SignUpScreen(),
        AppRoutes.addEventRouteName: (context) => AddEvent(),
        AppRoutes.eventDetailsRouteName: (context) {
          final event =
              ModalRoute.of(context)!.settings.arguments as EventModel;
          return EventDetailsScreen(event: event);
        },
        AppRoutes.updateEventRouteName: (context) {
          final event =
              ModalRoute.of(context)!.settings.arguments as EventModel;
          return UpdateEventScreen(event: event);
        },
      },

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}
