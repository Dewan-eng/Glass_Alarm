import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// These use the full project path, so they can never fail:
import 'package:glass_alarm/src/features/alarms/data/alarm_repository.dart';
import 'package:glass_alarm/src/features/alarms/presentation/alarm_screen.dart';
import 'package:glass_alarm/src/utils/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Database
  final repository = AlarmRepository();
  await repository.init();

  // 2. Initialize Notifications
  await NotificationService().init();

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      // We removed 'const' here because AlarmScreen changes over time
      home: AlarmScreen(),
    );
  }
}
