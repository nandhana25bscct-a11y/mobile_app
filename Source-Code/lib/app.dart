import 'dart:async';

import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/favorite_courses_store.dart';
import 'services/training_centre_reviews_store.dart';
import 'theme/app_theme.dart';

class SkillFlowApp extends StatefulWidget {
  const SkillFlowApp({super.key});

  @override
  State<SkillFlowApp> createState() => _SkillFlowAppState();
}

class _SkillFlowAppState extends State<SkillFlowApp> {
  late final FavoriteCoursesStore _favorites;
  late final TrainingCentreReviewsStore _centreReviews;
  int _selectedIndex = 0;
  bool _showSplash = true;
  bool _showWelcome = true;
  bool _showLogin = false;
  bool _showRegistration = false;
  bool _showForgotPassword = false;

  @override
  void initState() {
    super.initState();
    _favorites = FavoriteCoursesStore();
    _centreReviews = TrainingCentreReviewsStore();
    unawaited(_favorites.load());
    unawaited(_centreReviews.load());
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      setState(() => _showSplash = false);
    });
  }

  @override
  void dispose() {
    _favorites.dispose();
    _centreReviews.dispose();
    super.dispose();
  }

  Widget _buildHome(List<Widget> destinations) {
    if (_showSplash) return const SplashScreen();
    if (_showForgotPassword) {
      return ForgotPasswordScreen(
        onBack: () => setState(() => _showForgotPassword = false),
      );
    }
    if (_showRegistration) {
      return RegistrationScreen(
        onBack: () => setState(() => _showRegistration = false),
      );
    }
    if (_showLogin) {
      return LoginScreen(
        onBack: () => setState(() => _showLogin = false),
        onRegister: () => setState(() => _showRegistration = true),
        onForgotPassword: () => setState(() => _showForgotPassword = true),
      );
    }
    if (_showWelcome) {
      return WelcomeScreen(
        onGetStarted: () => setState(() => _showWelcome = false),
        onLogin: () => setState(() => _showLogin = true),
      );
    }

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.bookmark_border_rounded), selectedIcon: Icon(Icons.bookmark_rounded), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        favorites: _favorites,
      ),
      ExploreScreen(
        favorites: _favorites,
        centreReviews: _centreReviews,
      ),
      SavedScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        favorites: _favorites,
      ),
      ProfileScreen(
        onLogout: () => setState(() {
          _selectedIndex = 0;
          _showWelcome = true;
          _showLogin = false;
          _showRegistration = false;
          _showForgotPassword = false;
        }),
      ),
    ];

    return MaterialApp(
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _buildHome(destinations),
    );
  }
}
