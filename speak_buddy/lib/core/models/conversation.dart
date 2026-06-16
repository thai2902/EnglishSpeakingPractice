import 'user_profile.dart';

/// Who sent a message in the conversation.
enum MessageSender { user, bara }

/// A single message in a conversation.
class ChatMessage {
  final String id;
  final MessageSender sender;
  final String text;
  final DateTime timestamp;
  final String? correctedText;
  final String? suggestion;

  const ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.timestamp,
    this.correctedText,
    this.suggestion,
  });
}

/// Conversation type.
enum ConversationType { freeTalk, scenario, shadowing }

/// A full conversation session with Bara.
class Conversation {
  final String id;
  final ConversationType type;
  final String? scenarioId;
  final AiMode aiMode;
  final List<ChatMessage> messages;
  final DateTime startedAt;
  final DateTime? endedAt;
  final double? durationMinutes;
  final int? wordsSpoken;

  const Conversation({
    required this.id,
    required this.type,
    this.scenarioId,
    required this.aiMode,
    this.messages = const [],
    required this.startedAt,
    this.endedAt,
    this.durationMinutes,
    this.wordsSpoken,
  });

  Conversation copyWith({
    List<ChatMessage>? messages,
    DateTime? endedAt,
    double? durationMinutes,
    int? wordsSpoken,
  }) {
    return Conversation(
      id: id,
      type: type,
      scenarioId: scenarioId,
      aiMode: aiMode,
      messages: messages ?? this.messages,
      startedAt: startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      wordsSpoken: wordsSpoken ?? this.wordsSpoken,
    );
  }
}
