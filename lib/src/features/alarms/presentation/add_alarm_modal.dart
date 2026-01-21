import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glass_alarm/src/features/alarms/domain/alarm.dart';
import 'alarm_controller.dart';
import 'day_selector.dart';

class AddAlarmModal extends ConsumerStatefulWidget {
  const AddAlarmModal({super.key});

  @override
  ConsumerState<AddAlarmModal> createState() => _AddAlarmModalState();
}

class _AddAlarmModalState extends ConsumerState<AddAlarmModal> {
  DateTime _selectedTime = DateTime.now();
  List<int> _selectedDays = [];
  final TextEditingController _labelController = TextEditingController();

  void _saveAlarm() {
    final newAlarm = Alarm(
      time: _selectedTime,
      daysActive: _selectedDays,
      label: _labelController.text.isEmpty ? 'Alarm' : _labelController.text,
      isToggled: true,
    );

    // Save to database via Riverpod
    ref.read(alarmListProvider.notifier).addAlarm(newAlarm);

    // Close the modal
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: 600, // Fixed height for the sheet
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("New Alarm",
                  style: Theme.of(context).textTheme.headlineSmall),
              IconButton(
                icon: const Icon(Icons.check, color: Colors.cyanAccent),
                onPressed: _saveAlarm,
              )
            ],
          ),
          const SizedBox(height: 20),

          // Tactile Time Picker
          SizedBox(
            height: 200,
            child: CupertinoTheme(
              data: const CupertinoThemeData(
                brightness: Brightness.dark,
                textTheme: CupertinoTextThemeData(
                  dateTimePickerTextStyle:
                      TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                use24hFormat: true,
                initialDateTime: _selectedTime,
                onDateTimeChanged: (val) {
                  setState(() => _selectedTime = val);
                },
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Day Selector
          const Text("REPEAT",
              style: TextStyle(
                  letterSpacing: 1.5, fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 10),
          DaySelector(
            selectedDays: _selectedDays,
            onDaySelected: (day) {
              setState(() {
                if (_selectedDays.contains(day)) {
                  _selectedDays.remove(day);
                } else {
                  _selectedDays.add(day);
                }
              });
            },
          ),

          const SizedBox(height: 30),

          // Label Input
          TextField(
            controller: _labelController,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: "LABEL",
              labelStyle: const TextStyle(
                  color: Colors.grey, fontSize: 12, letterSpacing: 1.5),
              enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
              focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.cyanAccent)),
            ),
          ),
        ],
      ),
    );
  }
}
