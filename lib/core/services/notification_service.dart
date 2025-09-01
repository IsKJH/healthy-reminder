import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../features/reminder/domain/models/reminder_type.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  static NotificationService get instance => _instance;

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  final Map<ReminderType, Timer?> _activeTimers = {};

  bool _isInitialized = false;

  Future<bool> initialize() async {
    if (_isInitialized) return true;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Seoul'));

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);

    final result = await _notifications.initialize(initSettings);
    _isInitialized = result ?? false;

    if (kDebugMode) {
      print(_isInitialized ? '✅ 알림 서비스 초기화 완료' : '❌ 알림 서비스 초기화 실패');
    }

    return _isInitialized;
  }

  /// 즉시 알림 시작
  Future<void> startInstantNotification({required ReminderType type}) async {
    if (!_isInitialized) {
      await initialize();
    }

    // 기존 타이머가 있다면 먼저 중지
    await stopPeriodicNotification(type);

    if (kDebugMode) {
      print('🚀 ${type.title} 알림 시작');
    }

    // 즉시 첫 번째 알림 발송
    await _sendNotification(type);
  }

  /// 주기적 알림 시작
  Future<void> startPeriodicNotification({
    required ReminderType type,
    required int intervalMinutes,
  }) async {
    if (!_isInitialized) {
      await initialize();
    }

    // 기존 타이머가 있다면 먼저 중지
    await stopPeriodicNotification(type);

    if (kDebugMode) {
      print('🚀 ${type.title} 주기적 알림 시작 ($intervalMinutes분 간격)');
    }

    // 즉시 첫 번째 알림 발송
    await _sendNotification(type);

    // 이후 주기적으로 알림 발송하는 타이머 설정
    _activeTimers[type] = Timer.periodic(Duration(minutes: intervalMinutes), (
      timer,
    ) async {
      await _sendNotification(type);
    });

    if (kDebugMode) {
      print('⏰ 다음 알림은 $intervalMinutes분 후에 발송됩니다');
    }
  }

  /// 주기적 알림 중지
  Future<void> stopPeriodicNotification(ReminderType type) async {
    final timer = _activeTimers[type];
    if (timer != null) {
      timer.cancel();
      _activeTimers.remove(type);

      if (kDebugMode) {
        print('⏹️ ${type.title} 주기적 알림 중지됨');
      }
    }
  }

  /// 실제 알림 발송
  Future<void> _sendNotification(ReminderType type) async {
    const androidDetails = AndroidNotificationDetails(
      'health_reminders',
      '건강알림',
      channelDescription: '물 마시기, 자세 교정 등 건강 관련 알림',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      playSound: true,
      enableVibration: true,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.show(
      _getNotificationId(type),
      _getTitle(type),
      _getBody(type),
      notificationDetails,
    );

    if (kDebugMode) {
      final now = DateTime.now();
      final timeStr =
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
      print('📱 ${type.title} 알림 발송: $timeStr');
    }
  }

  /// 현재 활성화된 알림 상태 확인
  bool isActive(ReminderType type) {
    return _activeTimers.containsKey(type) && _activeTimers[type] != null;
  }

  /// 모든 알림 중지
  Future<void> stopAllNotifications() async {
    for (final type in ReminderType.values) {
      await stopPeriodicNotification(type);
    }
    if (kDebugMode) {
      print('🛑 모든 알림이 중지되었습니다');
    }
  }

  // 각 타입별 고유 ID
  int _getNotificationId(ReminderType type) {
    switch (type) {
      case ReminderType.water:
        return 1001;
      case ReminderType.posture:
        return 1002;
      case ReminderType.eyeRest:
        return 1003;
      case ReminderType.stretching:
        return 1004;
      case ReminderType.breathing:
        return 1005;
    }
  }

  // 각 타입별 제목
  String _getTitle(ReminderType type) {
    switch (type) {
      case ReminderType.water:
        return "💧 물 마시기 알림";
      case ReminderType.posture:
        return "🧘 자세 교정 알림";
      case ReminderType.eyeRest:
        return "👀 눈 휴식 알림";
      case ReminderType.stretching:
        return "🚶 스트레칭 알림";
      case ReminderType.breathing:
        return "🫁 심호흡 알림";
    }
  }

  // 각 타입별 메시지
  String _getBody(ReminderType type) {
    switch (type) {
      case ReminderType.water:
        return "건강을 위해 물을 마실 시간이에요! 💧";
      case ReminderType.posture:
        return "허리를 펴고 어깨를 뒤로 젖혀보세요! 🧘";
      case ReminderType.eyeRest:
        return "20미터 먼 곳을 20초간 바라보며 눈을 쉬어주세요! 👀";
      case ReminderType.stretching:
        return "5분간 가벼운 스트레칭이나 걷기를 해보세요! 🚶";
      case ReminderType.breathing:
        return "깊게 숨을 들이마시고 내쉬며 마음을 차분히 하세요! 🫁";
    }
  }
}
