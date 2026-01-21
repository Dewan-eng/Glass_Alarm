import 'package:hive_flutter/hive_flutter.dart';
import '../domain/alarm.dart';

class AlarmRepository {
  static const String boxName = 'alarmsBox';

  Future<void> init() async {
    // Initialize Hive for Flutter
    await Hive.initFlutter();
    // Register the adapter (generated code)
    Hive.registerAdapter(AlarmAdapter());
    // Open the box (database table)
    await Hive.openBox<Alarm>(boxName);
  }

  Box<Alarm> get _box => Hive.box<Alarm>(boxName);

  List<Alarm> getAlarms() {
    return _box.values.toList();
  }

  Future<void> saveAlarm(Alarm alarm) async {
    await _box.put(alarm.id, alarm);
  }

  Future<void> deleteAlarm(String id) async {
    await _box.delete(id);
  }
}
