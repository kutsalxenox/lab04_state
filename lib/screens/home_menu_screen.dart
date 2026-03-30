import 'package:flutter/material.dart';

import '../app_router.dart';
import '../services/auth_service.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  Future<bool?> _showLogoutDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Log out'),
          content: const Text('Do you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Log out'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final shouldLogout = await _showLogoutDialog(context);

    if (shouldLogout == true && context.mounted) {
      const AuthService().logout();
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.login,
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }

        await _handleLogout(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Lab 04 — State'),
          actions: [
            TextButton(
              onPressed: () => _handleLogout(context),
              child: const Text('Logout'),
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRouter.counter),
                child: const Text('Part 2 — Counter'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRouter.lifecycle),
                child: const Text('Part 3 — Lifecycle'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRouter.todo),
                child: const Text('Part 5 — To-Do List'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, AppRouter.welcome),
                icon: const Icon(Icons.home),
                label: const Text('Home'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRouter.notFound),
                child: const Text('(404)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}