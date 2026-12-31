import 'dart:async';

import 'package:flutter/material.dart';

import 'models/demo_profile.dart';
import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';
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

  @override
  void initState() {
    super.initState();
    _favorites = FavoriteCoursesStore();
    _centreReviews = TrainingCentreReviewsStore();
    unawaited(_favorites.load());
    unawaited(_centreReviews.load());
  }

  @override
  void dispose() {
    _favorites.dispose();
    _centreReviews.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/welcome': (_) => const WelcomeScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegistrationScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/progress': (_) => const ProgressScreen(),
        '/home': (context) {
          final arguments = ModalRoute.of(context)?.settings.arguments;
          final profile = arguments is DemoProfile
              ? arguments
              : DemoProfile.defaultProfile;
          return _SkillFlowHomeScreen(
            favorites: _favorites,
            centreReviews: _centreReviews,
            profile: profile,
          );
        },
      },
    );
  }
}

class _SkillFlowHomeScreen extends StatefulWidget {
  const _SkillFlowHomeScreen({
    required this.favorites,
    required this.centreReviews,
    required this.profile,
  });

  final FavoriteCoursesStore favorites;
  final TrainingCentreReviewsStore centreReviews;
  final DemoProfile profile;

  @override
  State<_SkillFlowHomeScreen> createState() => _SkillFlowHomeScreenState();
}

class _SkillFlowHomeScreenState extends State<_SkillFlowHomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        favorites: widget.favorites,
        displayName: widget.profile.name,
      ),
      ExploreScreen(
        favorites: widget.favorites,
        centreReviews: widget.centreReviews,
      ),
      SavedScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
        favorites: widget.favorites,
      ),
      ProfileScreen(profile: widget.profile),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
