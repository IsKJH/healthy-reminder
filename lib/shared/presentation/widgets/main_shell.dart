import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/data/providers/user_provider.dart';
import 'menu_button.dart';

class MainShell extends ConsumerWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userProvider);
    return userState.when(
      error: (error, stack) => Text('에러'),
      loading: () => CircularProgressIndicator(),
      data: (user) {
        if (user == null) return Text('사용자 정보 없음');

        return Scaffold(
          appBar: AppBar(
            title: Text("건강요정", style: TextStyle(fontSize: 22)),
            centerTitle: true,
          ),
          body: SafeArea(child: child),
          drawer: Drawer(
            backgroundColor: Colors.white,
            child: Column(
              children: [
                // 프로필 카드
                Container(
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue.shade50,
                        ),
                        child: CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(
                            user.gender.type == "male"
                                ? "assets/male_profile.png"
                                : "assets/female_profile.png",
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${user.nickname}님",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "환영합니다! 👋",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        SizedBox(height: 20),
                        CustomMenuButton(
                          icon: Icons.home,
                          title: "홈",
                          onTap: () {
                            context.go('/');
                            Navigator.of(context).pop();
                          },
                        ),
                        CustomMenuButton(
                          icon: Icons.notifications,
                          title: "알림 설정",
                          onTap: () {
                            context.go('/reminder');
                            Navigator.of(context).pop();
                          },
                        ),
                        CustomMenuButton(
                          icon: Icons.bar_chart,
                          title: "통계",
                          onTap: () {
                            context.go('/');
                            Navigator.of(context).pop();
                          },
                        ),
                        CustomMenuButton(
                          icon: Icons.settings,
                          title: "설정",
                          onTap: () {
                            context.go('/');
                            Navigator.of(context).pop();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // 하단 정보 카드
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "HealthyMe v1.0.0",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "건강한 하루 되세요! 🌟",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
