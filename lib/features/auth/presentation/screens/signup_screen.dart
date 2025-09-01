import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/domain/models/gender_type.dart';
import '../../../../shared/domain/models/user_model.dart';
import '../../../../shared/presentation/widgets/custom_text_field.dart';
import '../../data/providers/user_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  GenderType? gender = GenderType.male;
  String? nickname;
  int? age;

  bool get isFormValid {
    if (nickname == null || nickname!.trim().isEmpty) return false;
    if (gender == null) return false;
    if (age == null || age! <= 0) return false;
    return true;
  }

  Future<void> saveUserData() async {
    if (!isFormValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("모든 정보를 올바르게 입력해주세요!")));
      return;
    }
    try {
      UserModel userModel = UserModel(
        gender: gender!,
        nickname: nickname!.trim(),
        age: age!,
      );

      await ref.read(userProvider.notifier).saveUser(userModel);

      if (mounted) {
        context.go("/");
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("저장 중 오류가 발생했습니다!: $e")));
      }
    }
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  SizedBox(height: 20),
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: CircleAvatar(
                        radius: 65,
                        backgroundImage: AssetImage(
                          "assets/signup_profile.png",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "건강한 나를 만나보세요!",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "맞춤형 건강 알림으로 더 나은 하루를",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 1,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          label: '닉네임',
                          hintText: '닉네임',
                          onChanged: (value) {
                            setState(() {
                              nickname = value;
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        CustomTextField(
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9]+'),
                            ),
                          ],
                          label: '나이',
                          hintText: '나이',
                          maxLength: 3,
                          counterText: "",
                          onChanged: (value) {
                            setState(() {
                              if (value.isEmpty) {
                                age = null;
                              } else {
                                age = int.tryParse(value);
                              }
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        Text(
                          "성별",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          spacing: 8,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => gender = GenderType.male),
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: gender == GenderType.male
                                        ? Colors.blue
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: gender == GenderType.male
                                          ? Colors.blue
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 8,
                                    children: [
                                      Icon(
                                        Icons.male,
                                        color: gender == GenderType.male
                                            ? Colors.white
                                            : Colors.grey,
                                      ),
                                      Text(
                                        '남성',
                                        style: TextStyle(
                                          color: gender == GenderType.male
                                              ? Colors.white
                                              : Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => gender = GenderType.female),
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: gender == GenderType.female
                                        ? Colors.pink
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: gender == GenderType.female
                                          ? Colors.pink
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 8,
                                    children: [
                                      Icon(
                                        Icons.female,
                                        color: gender == GenderType.female
                                            ? Colors.white
                                            : Colors.grey,
                                      ),
                                      Text(
                                        '여성',
                                        style: TextStyle(
                                          color: gender == GenderType.female
                                              ? Colors.white
                                              : Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        GestureDetector(
                          onTap: () => setState(() {
                            if (isFormValid) {
                              saveUserData();
                            }
                          }),
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: !isFormValid
                                  ? Colors.grey[200]
                                  : Colors.blue,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              '시작하기',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isFormValid
                                    ? Colors.white
                                    : Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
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
        ),
      ),
    );
  }
}
