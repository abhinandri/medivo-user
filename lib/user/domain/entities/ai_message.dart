
class AiMessage {
  final String content;
  final bool isUser;
  final DateTime createdAt;

  const AiMessage({
    required this.content,
    required this.isUser,
    required this.createdAt,
  });
}
