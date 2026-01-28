import 'package:flutter/material.dart';
import 'package:brainbyte/features/onboarding/screens/splash_screen.dart';
import 'package:brainbyte/features/onboarding/screens/welcome_screen.dart';
import 'package:brainbyte/features/onboarding/screens/age_selection_screen.dart';
import 'package:brainbyte/features/onboarding/screens/consent_screen.dart';
import 'package:brainbyte/features/home/screens/home_screen.dart';
import 'package:brainbyte/features/check_in/screens/check_in_screen.dart';
import 'package:brainbyte/features/mood/screens/mood_log_screen.dart';
import 'package:brainbyte/features/mood/screens/mood_history_screen.dart';
import 'package:brainbyte/features/toolkit/screens/toolkit_screen.dart';
import 'package:brainbyte/features/crisis/screens/crisis_screen.dart';
import 'package:brainbyte/features/crisis/screens/helplines_screen.dart';
import 'package:brainbyte/features/profile/screens/profile_screen.dart';
import 'package:brainbyte/features/toolkit/screens/breathing_exercise_screen.dart';
import 'package:brainbyte/features/journal/screens/journal_screen.dart';
import 'package:brainbyte/features/academic/screens/academic_stress_screen.dart';
import 'package:brainbyte/features/achievements/screens/achievements_screen.dart';
import 'package:brainbyte/features/sounds/screens/calm_sounds_screen.dart';

/// App Route Names
class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String ageSelection = '/age-selection';
  static const String consent = '/consent';
  static const String home = '/home';
  static const String checkIn = '/check-in';
  static const String moodLog = '/mood-log';
  static const String moodHistory = '/mood-history';
  static const String toolkit = '/toolkit';
  static const String crisis = '/crisis';
  static const String helplines = '/helplines';
  static const String profile = '/profile';
  static const String breathing = '/breathing';
  static const String journal = '/journal';
  static const String academicStress = '/academic-stress';
  static const String achievements = '/achievements';
  static const String calmSounds = '/calm-sounds';
}

/// App Router with route generation
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _fadeRoute(const SplashScreen(), settings);
      
      case AppRoutes.welcome:
        return _slideRoute(const WelcomeScreen(), settings);
      
      case AppRoutes.ageSelection:
        return _slideRoute(const AgeSelectionScreen(), settings);
      
      case AppRoutes.consent:
        return _slideRoute(const ConsentScreen(), settings);
      
      case AppRoutes.home:
        return _fadeRoute(const HomeScreen(), settings);
      
      case AppRoutes.checkIn:
        return _slideRoute(const CheckInScreen(), settings);
      
      case AppRoutes.moodLog:
        return _slideUpRoute(const MoodLogScreen(), settings);
      
      case AppRoutes.moodHistory:
        return _slideRoute(const MoodHistoryScreen(), settings);
      
      case AppRoutes.toolkit:
        return _slideRoute(const ToolkitScreen(), settings);
      
      case AppRoutes.crisis:
        return _fadeRoute(const CrisisScreen(), settings);
      
      case AppRoutes.helplines:
        return _slideUpRoute(const HelplinesScreen(), settings);
      
      case AppRoutes.profile:
        return _slideRoute(const ProfileScreen(), settings);
      
      case AppRoutes.breathing:
        return _slideRoute(const BreathingExerciseScreen(), settings);
      
      case AppRoutes.journal:
        return _slideRoute(const JournalScreen(), settings);
      
      case AppRoutes.academicStress:
        return _slideRoute(const AcademicStressScreen(), settings);
      
      case AppRoutes.achievements:
        return _slideRoute(const AchievementsScreen(), settings);
      
      case AppRoutes.calmSounds:
        return _slideRoute(const CalmSoundsScreen(), settings);
      
      default:
        return _fadeRoute(const SplashScreen(), settings);
    }
  }
  
  // Fade transition
  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
  
  // Slide from right transition
  static PageRouteBuilder _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
  
  // Slide from bottom transition (for modals)
  static PageRouteBuilder _slideUpRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic;
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}
