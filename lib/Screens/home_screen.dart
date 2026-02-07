import 'package:easy_localization/easy_localization.dart';
import 'package:evently/tabs/fav_tab.dart';
import 'package:evently/tabs/home_tab.dart';
import 'package:evently/tabs/profile_tab.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> tabs = [
    HomeTab(),
    const FavTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: tabs[selectedIndex],

      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        onPressed: () 
        {
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),

        child: BottomNavigationBar(
          currentIndex: selectedIndex,

          type: theme.bottomNavigationBarTheme.type ??
              BottomNavigationBarType.fixed,

          onTap: (value) =>
              setState(() => selectedIndex = value),

          items: [
            buildItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home_rounded,
              label: "home".tr(),
            ),

            buildItem(
              icon: Icons.favorite_border_outlined,
              activeIcon: Icons.favorite,
              label: "love".tr(),
            ),

            buildItem(
              icon: Icons.person_outline,
              activeIcon: Icons.person,
              label: "profile".tr(),
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem buildItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 2,
        ),
        child: Icon(icon),
      ),

      activeIcon: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 2,
        ),
        child: Icon(activeIcon),
      ),

      label: label,
    );
  }
}
