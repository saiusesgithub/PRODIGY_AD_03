import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const StopwatchApp());
}

class StopwatchApp extends StatelessWidget {
  const StopwatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stopwatch',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const StopwatchScreen(),
    );
  }
}

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  late Stopwatch _stopwatch;
  late Timer _timer;

  String _formattedTime = '00:00:00';

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch();
  }

  @override
  void dispose() {
    if (_stopwatch.isRunning) {
      _timer.cancel();
    }
    super.dispose();
  }

  void _startTimer() {
    _stopwatch.start();
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      setState(() {
        _formattedTime = _formatTime(_stopwatch.elapsedMilliseconds);
      });
    });
    setState(() {});
  }

  void _pauseTimer() {
    _stopwatch.stop();
    _timer.cancel();
    setState(() {});
  }

  void _resetTimer() {
    _stopwatch.reset();
    _stopwatch.stop();
    if (mounted && _formattedTime != '00:00:00') {
       // If timer was running, cancel it
       // We check if _timer is initialized by checking if it was ever started or simply by try-catch or null check if we made it nullable.
       // But since we only call reset, we can just ensure we cancel if it was active.
       // However, simpler logic:
    }
    // To be safe with the non-nullable _timer, we only cancel if we started it.
    // But actually, we can just reset the string.
    // If it was running, we need to cancel the periodic callback.
    // A simple way is to check if it's running before stopping.
    // But _stopwatch.stop() is already called.
    // We need to cancel the periodic timer if it exists.
    try {
      _timer.cancel();
    } catch (e) {
      // Timer might not be initialized yet
    }
    
    setState(() {
      _formattedTime = '00:00:00';
    });
  }

  String _formatTime(int milliseconds) {
    int hundreds = (milliseconds / 10).truncate();
    int seconds = (hundreds / 100).truncate();
    int minutes = (seconds / 60).truncate();

    String minutesStr = (minutes % 60).toString().padLeft(2, '0');
    String secondsStr = (seconds % 60).toString().padLeft(2, '0');
    String hundredsStr = (hundreds % 100).toString().padLeft(2, '0');

    return "$minutesStr:$secondsStr:$hundredsStr";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'STOPWATCH',
              style: TextStyle(
                fontSize: 24,
                letterSpacing: 4,
                fontWeight: FontWeight.w300,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 40),
            // Time Display
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
              child: Text(
                _formattedTime,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF38BDF8),
                ),
              ),
            ),
            const SizedBox(height: 60),
            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(
                  label: 'Start',
                  color: const Color(0xFF22C55E),
                  onPressed: _stopwatch.isRunning ? null : _startTimer,
                ),
                const SizedBox(width: 20),
                _buildButton(
                  label: 'Pause',
                  color: const Color(0xFFF59E0B),
                  onPressed: _stopwatch.isRunning ? _pauseTimer : null,
                ),
                const SizedBox(width: 20),
                _buildButton(
                  label: 'Reset',
                  color: const Color(0xFFEF4444),
                  onPressed: (_stopwatch.elapsedMilliseconds > 0 || _stopwatch.isRunning) ? _resetTimer : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required Color color,
    required VoidCallback? onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 5,
        disabledBackgroundColor: color.withValues(alpha: 0.3),
        disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
      ),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
