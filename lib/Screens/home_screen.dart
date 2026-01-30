import 'package:evently/tabs/fav_tab.dart';
import 'package:evently/tabs/home_tab.dart';
import 'package:evently/tabs/profile_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> tabs = const [
    HomeTab(),
    FavTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, 
      body: tabs[selectedIndex],

      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: theme.floatingActionButtonTheme.backgroundColor,
        foregroundColor: theme.floatingActionButtonTheme.foregroundColor,
        onPressed: () {},
        child: const Icon(Icons.add),
         
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(topLeft:Radius.circular(25), topRight: Radius.circular(25)),
        child: BottomNavigationBar(
          backgroundColor:theme.bottomNavigationBarTheme.backgroundColor, 
          selectedItemColor:theme.bottomNavigationBarTheme.selectedItemColor, 
          unselectedItemColor:theme.bottomNavigationBarTheme.unselectedItemColor, 
          type: theme.bottomNavigationBarTheme.type ?? BottomNavigationBarType.fixed,
          currentIndex: selectedIndex,
          onTap: (value) => setState(() => selectedIndex = value),
          items: [
            buildItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home_rounded,
              label: "Home",
            ),
            buildItem(
              icon: Icons.favorite_border_outlined,
              activeIcon: Icons.favorite,
              label: "Love",
            ),
            buildItem(
              icon: Icons.person_outline,
              activeIcon: Icons.person,
              label: "Profile",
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        child: Icon(icon),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        child: Icon(activeIcon),
      ),
      label: label,
    );
  }
}
