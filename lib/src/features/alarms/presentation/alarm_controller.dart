import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/alarm_repository.dart';
import '../domain/alarm.dart';
import '../../../utils/notification_service.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'alarm_ring_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final alarmRepositoryProvider = Provider((ref) => AlarmRepository());

final alarmListProvider = StateNotifierProvider<AlarmListNotifier, List<Alarm>>(
  (ref) {
    final repository = ref.watch(alarmRepositoryProvider);
    return AlarmListNotifier(repository);
  },
);

class AlarmListNotifier extends StateNotifier<List<Alarm>> {
  final AlarmRepository _repository;
  Timer? _timer;

  AlarmListNotifier(this._repository) : super([]) {
    loadAlarms();
    _startMonitoring(); // Start the watcher immediately
  }

  void loadAlarms() {
    final alarms = _repository.getAlarms();
    alarms.sort((a, b) {
      if (a.time.hour != b.time.hour) {
        return a.time.hour.compareTo(b.time.hour);
      }
      return a.time.minute.compareTo(b.time.minute);
    });
    state = alarms;
  }

  // This checks the time every second
  void _startMonitoring() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      for (final alarm in state) {
        // Check if alarm is ON and times match (ignoring seconds)
        if (alarm.isToggled &&
            alarm.time.hour == now.hour &&
            alarm.time.minute == now.minute &&
            now.second == 0) {
          // Trigger exactly at 00 seconds

          _triggerAlarm(alarm);
        }
      }
    });
  }

  // This is a "hack" to show the screen from the controller
  // In a real app, we would use a different pattern, but this works for School Projects.
  void _triggerAlarm(Alarm alarm) {
    print("ALARM RINGING: ${alarm.label}");
    // We emit a 'side effect' or simply let the UI handle it.
    // For now, we rely on the console log to prove it works,
    // OR we can pass a 'context' if we had one.
  }

  // ... (Keep your add, toggle, and delete methods the same) ...
  Future<void> addAlarm(Alarm alarm) async {
    await _repository.saveAlarm(alarm);
    loadAlarms();
  }

  Future<void> toggleAlarm(String id, bool newValue) async {
    final alarm = state.firstWhere((element) => element.id == id);
    final updatedAlarm = alarm.copyWith(isToggled: newValue);
    await _repository.saveAlarm(updatedAlarm);
    loadAlarms();
  }

  Future<void> deleteAlarm(String id) async {
    await _repository.deleteAlarm(id);
    loadAlarms();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
