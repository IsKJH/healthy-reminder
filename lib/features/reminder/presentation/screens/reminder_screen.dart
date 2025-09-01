import 'package:flutter/material.dart';
import 'package:healthy_reminder/core/services/notification_service.dart';
import 'package:healthy_reminder/features/reminder/domain/models/reminder_settings.dart';
import 'package:healthy_reminder/features/reminder/domain/models/reminder_type.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  // 각 타입별 설정을 Map으로 관리
  late Map<ReminderType, ReminderSettings> _settings;

  @override
  void initState() {
    super.initState();
    // 초기 설정 생성
    _settings = {};
    for (final type in ReminderType.values) {
      _settings[type] = ReminderSettings.getDefault(type);
    }
  }

  Future<void> _toggleReminder(ReminderType type) async {
    setState(() {
      final current = _settings[type]!;
      _settings[type] = current.copyWith(isEnabled: !current.isEnabled);
    });

    final newSetting = _settings[type]!;

    if (newSetting.isEnabled) {
      await NotificationService.instance.startPeriodicNotification(
        type: type,
        intervalMinutes: newSetting.intervalInMinutes,
      );
    } else {
      await NotificationService.instance.stopPeriodicNotification(type);
    }
  }

  void _updateInterval(ReminderType type, int intervalInMinutes) {
    setState(() {
      _settings[type] = _settings[type]!.copyWith(
        intervalInMinutes: intervalInMinutes,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.1),
                spreadRadius: 2,
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(
                    Icons.notifications_active,
                    color: Colors.blue.shade400,
                    size: 28,
                  ),
                  SizedBox(width: 12),
                  Text(
                    "건강 알림 설정",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                "건강한 하루를 위한 맞춤 알림을 설정하세요",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              SizedBox(height: 30),
              // 각 알림 타입별 설정 카드
              ...ReminderType.values.map((reminderType) {
                final setting = _settings[reminderType]!;
                return Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200, width: 1),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: reminderType.color.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                reminderType.emoji,
                                style: TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  reminderType.title,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade800,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  reminderType.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: setting.isEnabled,
                            onChanged: (value) => _toggleReminder(reminderType),
                            activeThumbColor: reminderType.color,
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // 간격 설정
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.schedule,
                              color: Colors.grey.shade600,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "간격: ",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              setting.intervalText,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () => _showIntervalDialog(
                                context,
                                reminderType,
                                setting,
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: reminderType.color.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "변경",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: reminderType.color,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: Colors.blue.shade600,
                      size: 24,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "알림을 활성화하면 설정된 간격마다 건강 알림을 받을 수 있어요!",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showIntervalDialog(
    BuildContext context,
    ReminderType type,
    ReminderSettings setting,
  ) {
    final List<int> intervals = [
      1, 5, 10, 15, 20, 30, // 분 단위 (1분은 테스트용)
      60, 90, 120, 180, 240, // 시간 단위
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Text(type.emoji, style: TextStyle(fontSize: 24)),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                '${type.title} 알림 간격',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: intervals.length,
            itemBuilder: (context, index) {
              final interval = intervals[index];
              final isSelected = setting.intervalInMinutes == interval;

              return ListTile(
                title: Text(
                  _getIntervalText(interval),
                  style: TextStyle(
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected ? type.color : null,
                  ),
                ),
                trailing: isSelected
                    ? Icon(Icons.check, color: type.color)
                    : null,
                onTap: () {
                  _updateInterval(type, interval);
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('취소'),
          ),
        ],
      ),
    );
  }

  String _getIntervalText(int minutes) {
    if (minutes < 60) {
      return '$minutes분마다';
    } else {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;
      if (remainingMinutes == 0) {
        return '$hours시간마다';
      } else {
        return '$hours시간 $remainingMinutes분마다';
      }
    }
  }
}
