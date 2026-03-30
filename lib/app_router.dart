import 'package:flutter/material.dart';

import 'screens/counter_screen.dart';
import 'screens/home_menu_screen.dart';
import 'screens/lifecycle_screen.dart';
import 'screens/login_screen.dart';
import 'screens/not_found_screen.dart';
import 'screens/todo_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/auth_service.dart';

class AppRouter {
  static const String login = '/login';
  static const String home = '/home';
  static const String counter = '/counter';
  static const String lifecycle = '/lifecycle';
  static const String todo = '/todo';
  static const String welcome = '/welcome';
  static const String notFound = '/404';

  static const Set<String> _protectedRoutes = {
    home,
    counter,
    lifecycle,
    todo,
    welcome,
    notFound,
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final authService = const AuthService();
    final routeName = settings.name ?? login;

    if (_protectedRoutes.contains(routeName) && !authService.isAuthenticated) {
      return MaterialPageRoute(
        builder: (_) => const LoginScreen(),
        settings: const RouteSettings(name: login),
      );
    }

    if ((routeName == '/' || routeName == login) && authService.isAuthenticated) {
      return MaterialPageRoute(
        builder: (_) => const HomeMenuScreen(),
        settings: const RouteSettings(name: home),
      );
    }

    switch (routeName) {
      case '/':
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: const RouteSettings(name: login),
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeMenuScreen(),
          settings: const RouteSettings(name: home),
        );
      case counter:
        return MaterialPageRoute(
          builder: (_) => const CounterScreen(),
          settings: const RouteSettings(name: counter),
        );
      case lifecycle:
        return MaterialPageRoute(
          builder: (_) => const LifecycleScreen(),
          settings: const RouteSettings(name: lifecycle),
        );
      case todo:
        return MaterialPageRoute(
          builder: (_) => const TodoScreen(),
          settings: const RouteSettings(name: todo),
        );
      case welcome:
        return MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: const RouteSettings(name: welcome),
        );
      case notFound:
        return MaterialPageRoute(
          builder: (_) => const NotFoundScreen(),
          settings: const RouteSettings(name: notFound),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: const RouteSettings(name: login),
        );
    }
  }
}