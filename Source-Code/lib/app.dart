import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  int _selectedIndex = 0;
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      setState(() => _showSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onExplore: () => setState(() => _selectedIndex = 1)),
      const ExploreScreen(),
      const ProgressScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _showSplash
          ? const SplashScreen()
          : Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Learn'),
                  NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Explore'),
                  NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Progress'),
                  NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
                ],
              ),
        ),
    );
  }
}
