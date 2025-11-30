class Message {
  final String id;
  final String text;
  final String sender; // 'user' or 'stranger'
  final DateTime timestamp;

  Message({
    required this.id,
    required this.text,
    required this.sender,
    required this.timestamp,
  });
}
