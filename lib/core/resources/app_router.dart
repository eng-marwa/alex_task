import 'package:alex_task/features/auth/presentation/login_page.dart';
import 'package:alex_task/features/home/presentation/home_page.dart';
import 'package:alex_task/features/onboarding/onboarding_page.dart';
import 'package:alex_task/features/splash/splash_page.dart';
import 'package:flutter/material.dart';

class RoutePaths {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String onboarding = '/onboarding';
}

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case RoutePaths.onboarding:
        return MaterialPageRoute(
          builder: (_) =>
              const OnboardingPage(), // Replace with your OnboardingPage
        );
      case RoutePaths.login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(), // Replace with your LoginPage
        );
      case RoutePaths.home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(), // Replace with your HomePage
        );
      default:
        return onUnknownRoute(settings);
    }
  }

  static Route<dynamic>? onUnknownRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(child: Text('No Route Found')),
      ), // Fallback to SplashPage
    );
  }
}
