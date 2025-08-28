import 'package:healthy_reminder/shared/features/models/gender_type.dart';

class UserModel {
  final GenderType gender;
  final String nickname;
  final int age;

  UserModel({required this.gender, required this.nickname, required this.age});

  Map<String, dynamic> toPreferences() {
    return {"gender": gender.type, "nickname": nickname, "age": age};
  }

  factory UserModel.fromPreferences(Map<String, String> prefs) {
    return UserModel(
      gender: GenderType.values.firstWhere((e) => e.type == prefs["gender"]),
      nickname: prefs["nickname"]!,
      age: int.parse(prefs["age"]!),
    );
  }

  @override
  String toString() {
    return "UserModel(nickname: $nickname, age: $age, gender: $gender)";
  }
}
