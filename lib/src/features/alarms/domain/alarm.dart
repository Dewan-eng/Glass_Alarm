import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

// This file is generated automatically later.
// Don't worry if you see a red error line here for now.
part 'alarm.g.dart';

@HiveType(typeId: 0)
class Alarm extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime time;

  @HiveField(2)
  final List<int> daysActive;

  @HiveField(3)
  final String label;

  @HiveField(4)
  bool isToggled;

  @HiveField(5)
  final String soundUri;

  @HiveField(6)
  final bool vibration;

  Alarm({
    String? id,
    required this.time,
    this.daysActive = const [],
    this.label = 'Alarm',
    this.isToggled = true,
    this.soundUri = 'assets/sounds/default.mp3',
    this.vibration = true,
  }) : id = id ?? const Uuid().v4();

  Alarm copyWith({
    DateTime? time,
    List<int>? daysActive,
    String? label,
    bool? isToggled,
    String? soundUri,
    bool? vibration,
  }) {
    return Alarm(
      id: this.id,
      time: time ?? this.time,
      daysActive: daysActive ?? this.daysActive,
      label: label ?? this.label,
      isToggled: isToggled ?? this.isToggled,
      soundUri: soundUri ?? this.soundUri,
      vibration: vibration ?? this.vibration,
    );
  }
}
