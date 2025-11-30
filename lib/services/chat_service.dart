import 'dart:math';

class ChatService {
  static final Random _random = Random();

  static const List<String> conversationStarters = [
    'Hey there! 👋',
    'Hi! How are you?',
    'Hello! Nice to meet you',
    'Hey! What brings you here?',
    'Hi there! 😊',
  ];

  static const Map<String, List<String>> responses = {
    'greetings': [
      "Hey! I'm doing great, thanks for asking 😊",
      'Hi! Pretty good, just chilling. How about you?',
      "Hello! I'm good, excited to chat!",
      'Hey there! Doing well, what about you?',
    ],
    'hobbies': [
      'I love listening to music! What kind of music are you into?',
      "I'm really into gaming lately. Do you play anything?",
      'I enjoy reading and watching movies. Any recommendations?',
      'I like trying new coffee shops. Are you a coffee person?',
    ],
    'location': [
      "That's cool! I've always wanted to visit there. What's it like?",
      "Nice! How's the weather over there?",
      'Interesting! Is it a big city or more chill?',
      'That sounds awesome! What do you like most about living there?',
    ],
    'interests': [
      "That's really interesting! How did you get into that?",
      "Oh cool! I've been wanting to learn more about that",
      'Nice! That sounds fun. How long have you been doing it?',
      "That's awesome! Tell me more about it",
    ],
    'questions': [
      "Hmm, good question! I'd say...",
      'Let me think about that...',
      "That's an interesting question!",
      "I'm not sure, but I think...",
    ],
    'random': [
      "Haha that's funny 😄",
      'I totally get what you mean',
      'Same here! I can relate to that',
      "That's so true!",
      'Interesting perspective!',
      'I never thought about it that way',
      'That makes sense',
    ],
    'followUp': [
      'What about you?',
      'How about on your end?',
      'What do you think?',
      'Do you agree?',
      "What's your take on that?",
    ],
  };

  static String getConversationStarter() {
    return conversationStarters[_random.nextInt(conversationStarters.length)];
  }

  static String getContextualResponse(String userMessage) {
    final msg = userMessage.toLowerCase();

    // Greetings - using raw string to avoid escape issues
    if (RegExp(r'\b(hi|hello|hey|sup|wassup)\b').hasMatch(msg)) {
      return responses['greetings']![_random.nextInt(
        responses['greetings']!.length,
      )];
    }

    // Questions about hobbies/interests
    if (RegExp(
      r'\b(hobby|hobbies|like|enjoy|love|favorite|into)\b',
    ).hasMatch(msg)) {
      return responses['hobbies']![_random.nextInt(
        responses['hobbies']!.length,
      )];
    }

    // Location questions
    if (RegExp(r'\b(where|location|city|country|live|from)\b').hasMatch(msg)) {
      return responses['location']![_random.nextInt(
        responses['location']!.length,
      )];
    }

    // Questions
    if (msg.contains('?')) {
      final base =
          responses['questions']![_random.nextInt(
            responses['questions']!.length,
          )];
      final followUp =
          responses['followUp']![_random.nextInt(
            responses['followUp']!.length,
          )];
      return '$base $followUp';
    }

    // Default to random responses with occasional follow-up
    final randomResponse =
        responses['random']![_random.nextInt(responses['random']!.length)];

    // 40% chance to add a follow-up question
    if (_random.nextDouble() > 0.6) {
      final followUp =
          responses['followUp']![_random.nextInt(
            responses['followUp']!.length,
          )];
      return '$randomResponse $followUp';
    }

    return randomResponse;
  }

  /// Calculate realistic typing delay based on message length
  static int getTypingDelay(String message) {
    final baseDelay = message.length * 50;
    return baseDelay.clamp(1000, 3000);
  }
}
