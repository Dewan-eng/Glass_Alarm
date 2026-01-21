import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../features/alarms/presentation/alarm_controller.dart';
import '../features/alarms/presentation/alarm_ring_screen.dart';

class DigitalClock extends ConsumerStatefulWidget {
  const DigitalClock({super.key});

  @override
  ConsumerState<DigitalClock> createState() => _DigitalClockState();
}

class _DigitalClockState extends ConsumerState<DigitalClock> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();

    // This timer runs once every second (The "Heartbeat" of the app)
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();

      // 1. Update the visible clock
      setState(() {
        _currentTime = now;
      });

      // 2. CHECK FOR ALARMS (The new logic)
      // We read the list of saved alarms
      final alarms = ref.read(alarmListProvider);

      for (final alarm in alarms) {
        // If alarm is ON... and Hour matches... and Minute matches... and it is exactly 00 seconds
        if (alarm.isToggled &&
            alarm.time.hour == now.hour &&
            alarm.time.minute == now.minute &&
            now.second == 0) {
          // TRIGGER THE ALARM SCREEN!
          if (mounted) {
            // Check if screen is still valid
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => AlarmRingScreen(
                  label: alarm.label,
                  onDismiss: () => Navigator.pop(context),
                ),
              ),
            );
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Stop the timer when we leave the screen
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // The Big Time Text
        Text(
          DateFormat('HH:mm').format(_currentTime),
          style: const TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.w200,
            color: Colors.white,
            letterSpacing: -2,
          ),
        ),
        // The Date Text
        Text(
          DateFormat('EEEE, d MMMM').format(_currentTime).toUpperCase(),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.7),
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
