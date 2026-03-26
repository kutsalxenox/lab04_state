import 'dart:async';

import 'package:flutter/material.dart';

class LifecycleScreen extends StatefulWidget {
  const LifecycleScreen({super.key});

  @override
  State<LifecycleScreen> createState() => _LifecycleScreenState();
}

class _LifecycleScreenState extends State<LifecycleScreen> {
  late Timer _timer;
  int _seconds = 0;
  int _rebuilds = 0;

  String get _reminderMessage {
    if (_seconds >= 120) {
      return 'time to eat';
    }

    if (_seconds >= 60) {
      return 'time to drink water';
    }

    return '';
  }

  @override
  void initState() {
    super.initState();
    debugPrint('initState called');

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _seconds++;
        debugPrint('tick: $_seconds');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    _rebuilds++;
    debugPrint('build #$_rebuilds');

    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Widget alive for:',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '$_seconds seconds',
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (_reminderMessage.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                _reminderMessage,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 20),
            Text(
              'build() called: $_rebuilds times',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    debugPrint('dispose called');
    super.dispose();
  }
}