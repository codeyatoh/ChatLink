class Preferences {
  final List<String> interests;
  final List<String> customInterests;
  final List<int> ageRange; // [min, max]

  Preferences({
    required this.interests,
    required this.customInterests,
    required this.ageRange,
  });
}
