enum GenderType {
  male,
  female;

  String get type {
    switch (this) {
      case GenderType.male:
        return "male";
      case GenderType.female:
        return "female";
    }
  }
}
