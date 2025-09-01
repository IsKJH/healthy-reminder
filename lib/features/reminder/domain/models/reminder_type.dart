import 'package:flutter/material.dart';

enum ReminderType {
  water,
  posture,
  eyeRest,
  stretching,
  breathing;

  String get title {
    switch (this) {
      case ReminderType.water:
        return '물 마시기';
      case ReminderType.posture:
        return '자세 교정';
      case ReminderType.eyeRest:
        return '눈 휴식';
      case ReminderType.stretching:
        return '스트레칭';
      case ReminderType.breathing:
        return '심호흡';
    }
  }

  String get emoji {
    switch (this) {
      case ReminderType.water:
        return '💧';
      case ReminderType.posture:
        return '🧘';
      case ReminderType.eyeRest:
        return '👀';
      case ReminderType.stretching:
        return '🚶';
      case ReminderType.breathing:
        return '🫁';
    }
  }

  String get defaultInterval {
    switch (this) {
      case ReminderType.water:
        return '1시간마다';
      case ReminderType.posture:
        return '30분마다';
      case ReminderType.eyeRest:
        return '20분마다';
      case ReminderType.stretching:
        return '2시간마다';
      case ReminderType.breathing:
        return '3시간마다';
    }
  }

  String get description {
    switch (this) {
      case ReminderType.water:
        return '물 마실 시간이에요!';
      case ReminderType.posture:
        return '허리를 펴고 어깨를 뒤로!';
      case ReminderType.eyeRest:
        return '20-20-20 룰: 20미터 먼 곳을 20초간';
      case ReminderType.stretching:
        return '5분 걷기 or 간단 스트레칭';
      case ReminderType.breathing:
        return '깊게 숨쉬기 3회';
    }
  }

  Color get color {
    switch (this) {
      case ReminderType.water:
        return Colors.blue;
      case ReminderType.posture:
        return Colors.green;
      case ReminderType.eyeRest:
        return Colors.orange;
      case ReminderType.stretching:
        return Colors.purple;
      case ReminderType.breathing:
        return Colors.teal;
    }
  }

  IconData get icon {
    switch (this) {
      case ReminderType.water:
        return Icons.water_drop;
      case ReminderType.posture:
        return Icons.self_improvement;
      case ReminderType.eyeRest:
        return Icons.visibility;
      case ReminderType.stretching:
        return Icons.directions_walk;
      case ReminderType.breathing:
        return Icons.air;
    }
  }
}
