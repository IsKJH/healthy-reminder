import 'package:healthy_reminder/shared/domain/models/gender_type.dart';

class UserModel {
  final GenderType gender;
  final String nickname;
  final int age;

  UserModel({required this.gender, required this.nickname, required this.age});

  Map<String, dynamic> toPreferences() {
    return {"gender": gender.type, "nickname": nickname, "age": age};
  }

  Map<String, dynamic> toJson() => {
    'nickname': nickname,
    'age': age,
    'gender': gender.type,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    nickname: json['nickname'],
    age: json['age'],
    gender: GenderType.values.firstWhere((e) => e.type == json['gender']),
  );

  @override
  String toString() {
    return "UserModel(nickname: $nickname, age: $age, gender: $gender)";
  }
}
