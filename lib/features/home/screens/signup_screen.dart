import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:healthy_reminder/shared/features/models/gender_type.dart';
import 'package:healthy_reminder/shared/features/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../shared/widgets/custom_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
      SharedPreferences prefs = await SharedPreferences.getInstance();

      UserModel userModel = UserModel(
        gender: gender!,
        nickname: nickname!.trim(),
        age: age!,
      );

      await prefs.setString("nickname", userModel.nickname);
      await prefs.setString("age", userModel.age.toString());
      await prefs.setString("gender", userModel.gender.type.toString());
      if (mounted) {
        context.go("/");
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("저장 중 오류가 발생했습니다!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
            child: Center(
              child: Column(
                spacing: 10,
                children: [
                  SizedBox(
                    width: 500,
                    height: 300,
                    child: CircleAvatar(
                      backgroundImage: AssetImage("assets/signup_profile.png"),
                    ),
                  ),
                  Text(
                    "Join us for a Healthier you!",
                    style: TextStyle(fontSize: 20),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      CustomTextField(
                        label: '닉네임',
                        hintText: 'Nickname',
                        onChanged: (value) {
                          setState(() {
                            nickname = value;
                          });
                        },
                      ),
                      CustomTextField(
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9]+')),
                        ],
                        label: '나이',
                        hintText: 'Age',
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
                      Text("성별"),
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
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: gender == GenderType.male
                                        ? Colors.blue
                                        : Colors.grey,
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
                                      ? Colors.blue
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: gender == GenderType.female
                                        ? Colors.blue
                                        : Colors.grey,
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
                      Divider(height: 10),
                      GestureDetector(
                        onTap: () => setState(() {
                          if (isFormValid) {
                            saveUserData();
                          }
                        }),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isFormValid ? Colors.blue : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isFormValid ? Colors.blue : Colors.grey,
                            ),
                          ),
                          child: Text(
                            '저장',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isFormValid
                                  ? Colors.white
                                  : Colors.grey[700],
                            ),
                          ),
                        ),
                      ),
                    ],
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
