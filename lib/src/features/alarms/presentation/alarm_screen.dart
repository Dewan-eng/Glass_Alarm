import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/digital_clock.dart';
import '../../../shared/glass_container.dart';
import 'alarm_controller.dart';
import 'add_alarm_modal.dart';
import 'alarm_ring_screen.dart';
import 'dart:async';

class AlarmScreen extends ConsumerWidget {
  AlarmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alarms = ref.watch(alarmListProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. Background (Gradient for now, Image later)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const DigitalClock(), // Our new component
                  const SizedBox(height: 40),

                  // Alarm List Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "UPCOMING ALARMS",
                        style: TextStyle(
                          color: Colors.white70,
                          letterSpacing: 1.5,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle,
                            color: Colors.white, size: 28),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled:
                                true, // Allows the modal to be taller
                            backgroundColor: Colors
                                .transparent, // Lets our rounded corners show
                            builder: (context) => const AddAlarmModal(),
                          );
                        },
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  // The List of Alarms
                  Expanded(
                    child: alarms.isEmpty
                        ? Center(
                            child: Text(
                              "No Alarms Set",
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.3)),
                            ),
                          )
                        : ListView.builder(
                            itemCount: alarms.length,
                            itemBuilder: (context, index) {
                              final alarm = alarms[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: GlassContainer(
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    title: Text(
                                      "${alarm.time.hour.toString().padLeft(2, '0')}:${alarm.time.minute.toString().padLeft(2, '0')}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                    subtitle: Text(
                                      alarm.label,
                                      style: TextStyle(
                                          color: Colors.white.withOpacity(0.6)),
                                    ),
                                    // --- CHANGED SECTION STARTS HERE ---
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize
                                          .min, // Keep the row tight
                                      children: [
                                        // The Delete Button
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline,
                                              color: Colors.redAccent),
                                          onPressed: () {
                                            // Call the delete function from our controller
                                            ref
                                                .read(
                                                    alarmListProvider.notifier)
                                                .deleteAlarm(alarm.id);
                                          },
                                        ),
                                        const SizedBox(width: 8), // Spacing
                                        // The Toggle Switch
                                        Switch(
                                          value: alarm.isToggled,
                                          activeColor: Colors.cyanAccent,
                                          onChanged: (val) {
                                            ref
                                                .read(
                                                    alarmListProvider.notifier)
                                                .toggleAlarm(alarm.id, val);
                                          },
                                        ),
                                      ],
                                    ),
                                    // --- CHANGED SECTION ENDS HERE ---
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
