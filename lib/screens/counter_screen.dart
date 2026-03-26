import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _count = 0;
  String _message = 'Press + to start!';

  String _counterMessage({required bool increasing}) {
    if (_count == 10) {
      return 'target met';
    }

    if (_count == 5) {
      return 'close to reach your target';
    }

    return increasing ? 'Going up! 🚀' : 'Going down 📉';
  }

  void _increment() {
    setState(() {
      _count++;
      _message = _counterMessage(increasing: true);
    });
  }

  void _decrement() {
    setState(() {
      if (_count > 0) {
        _count--;
      }

      _message = _count == 0
          ? 'Cannot go lower!'
          : _counterMessage(increasing: false);
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _message = 'Reset! Fresh start 🔄';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Counter'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _message,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '$_count',
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrement,
                  child: const Text('−', style: TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 20),
                OutlinedButton(
                  onPressed: _reset,
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _increment,
                  child: const Text('+', style: TextStyle(fontSize: 24)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}