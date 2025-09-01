import 'package:healthy_reminder/features/reminder/domain/models/reminder_type.dart';

class ReminderSettings {
  final ReminderType type;
  final bool isEnabled;
  final int intervalInMinutes;

  const ReminderSettings({
    required this.type,
    required this.isEnabled,
    required this.intervalInMinutes,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'isEnabled': isEnabled,
      'intervalInMinutes': intervalInMinutes,
    };
  }

  factory ReminderSettings.fromJson(Map<String, dynamic> json) {
    return ReminderSettings(
      type: ReminderType.values.firstWhere((e) => e.name == json['type']),
      isEnabled: json['isEnabled'] ?? false,
      intervalInMinutes: json['intervalInMinutes'] ?? 60,
    );
  }

  ReminderSettings copyWith({
    ReminderType? type,
    bool? isEnabled,
    int? intervalInMinutes,
  }) {
    return ReminderSettings(
      type: type ?? this.type,
      isEnabled: isEnabled ?? this.isEnabled,
      intervalInMinutes: intervalInMinutes ?? this.intervalInMinutes,
    );
  }

  static ReminderSettings getDefault(ReminderType type) {
    switch (type) {
      case ReminderType.water:
        return ReminderSettings(
          type: type,
          isEnabled: false,
          intervalInMinutes: 60,
        );
      case ReminderType.posture:
        return ReminderSettings(
          type: type,
          isEnabled: false,
          intervalInMinutes: 30,
        );
      case ReminderType.eyeRest:
        return ReminderSettings(
          type: type,
          isEnabled: false,
          intervalInMinutes: 20,
        );
      case ReminderType.stretching:
        return ReminderSettings(
          type: type,
          isEnabled: false,
          intervalInMinutes: 120,
        );
      case ReminderType.breathing:
        return ReminderSettings(
          type: type,
          isEnabled: false,
          intervalInMinutes: 180,
        );
    }
  }

  String get intervalText {
    if (intervalInMinutes < 60) {
      return '$intervalInMinutes분마다';
    } else if (intervalInMinutes == 60) {
      return '1시간마다';
    } else {
      final hours = intervalInMinutes ~/ 60;
      final minutes = intervalInMinutes % 60;
      if (minutes == 0) {
        return '$hours시간마다';
      } else {
        return '$hours시간 $minutes분마다';
      }
    }
  }
}
