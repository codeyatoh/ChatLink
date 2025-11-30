class Stranger {
  final String location;
  final List<String> interests;
  final String avatarSeed;

  Stranger({
    required this.location,
    required this.interests,
    required this.avatarSeed,
  });

  static String generateAvatarSeed() {
    return DateTime.now().millisecondsSinceEpoch.toString() +
        (DateTime.now().microsecondsSinceEpoch % 1000).toString();
  }
}
