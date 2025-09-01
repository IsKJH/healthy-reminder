import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:healthy_reminder/core/services/notification_service.dart';
import 'package:healthy_reminder/features/auth/data/providers/user_provider.dart';
import 'package:healthy_reminder/features/reminder/domain/models/reminder_type.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

enum Selection { option1, option2 }

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String formattedDate = DateFormat("yyyy/MM/dd").format(DateTime.now());
  Selection selectionOption = Selection.option1;
  List week = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  List values = [0.8, 0.6, 0.2, 0.1, 0.3, 0.4, 0.9];

  Future<void> _showInstantNotification() async {
    await NotificationService.instance.startInstantNotification(
      type: ReminderType.water,
    );
  }

  // 10초 후 알림 (Timer 방식)
  Future<void> _showDelayedNotification(int seconds) async {
    Timer(Duration(seconds: seconds), () async {
      await NotificationService.instance.startPeriodicNotification(
        type: ReminderType.water,
        intervalMinutes: 1,
      );
    });
  }

  Future<void> _initializeNotifications() async {
    await NotificationService.instance.initialize();
  }

  Future<void> _requestPermission() async {
    final status = await Permission.notification.request();
    if (status.isGranted) {
      debugPrint("✅ 알림 권한 허용됨");
    } else if (status.isDenied) {
      debugPrint("❌ 알림 권한 거부됨");
    } else if (status.isPermanentlyDenied) {
      debugPrint("⚠️ 알림 권한이 영구적으로 거부됨 (설정에서 직접 허용 필요)");
      openAppSettings();
    }
  }

  @override
  void initState() {
    super.initState();
    _requestPermission();
    _initializeNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userProvider);
    return userState.when(
      error: (error, stack) => Text('에러'),
      loading: () => CircularProgressIndicator(),
      data: (user) {
        if (user == null) return Text('사용자 정보 없음');

        final String nickname = user.nickname;
        final String bgImage = user.gender.type == "male"
            ? "assets/male_profile.png"
            : "assets/female_profile.png";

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
                children: [
                  SizedBox(height: 20),
                  // 상단 프로필 카드
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue.shade50,
                              ),
                              child: CircleAvatar(
                                radius: 35,
                                backgroundImage: AssetImage(bgImage),
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "$nickname님, 안녕하세요! 👋",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "오늘도 건강한 하루 보내세요!",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.calendar_today,
                                color: Colors.blue,
                                size: 16,
                              ),
                              SizedBox(width: 8),
                              Text(
                                formattedDate,
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Daily Goal 카드
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.local_fire_department,
                            color: Colors.blue,
                            size: 30,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "오늘의 목표",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    "80",
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  Text(
                                    "%",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "좋음",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 활동 그래프 카드
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.bar_chart,
                              color: Colors.blue.shade400,
                              size: 24,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "활동 그래프",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<Selection>(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all(
                                EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 16,
                                ),
                              ),
                              shape: WidgetStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            segments: [
                              ButtonSegment(
                                value: Selection.option1,
                                label: Text(
                                  "주별",
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                              ButtonSegment(
                                value: Selection.option2,
                                label: Text(
                                  "월별",
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                            selected: {selectionOption},
                            onSelectionChanged: (Set<Selection> newSelection) {
                              selectionOption = newSelection.first;
                              setState(() {});
                            },
                          ),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: week.length,
                          itemBuilder: (BuildContext context, int index) {
                            Color progressColor = values[index] > 0.7
                                ? Colors.green.shade400
                                : values[index] > 0.4
                                ? Colors.orange.shade400
                                : Colors.red.shade400;

                            return Container(
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 40,
                                    child: Text(
                                      week[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Container(
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: FractionallySizedBox(
                                        widthFactor: values[index],
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: progressColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Text(
                                    "${(values[index] * 100).round()}%",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: progressColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        Align(
                          alignment: AlignmentGeometry.center,
                          child: Column(
                            children: [
                              SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        _showInstantNotification();
                                      },
                                      icon: Icon(Icons.notifications),
                                      label: Text("즉시 알림"),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        _showDelayedNotification(10);
                                      },
                                      icon: Icon(Icons.timer),
                                      label: Text("10초 후"),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                "※ 설정된 알림 확인은 '알림 설정' 메뉴에서 가능합니다",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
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
      },
    );
  }
}
