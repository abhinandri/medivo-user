
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<void> sendMessage({
    required String chatId,
    required String userId,
    required String doctorId,
    required MessageEntity message,
  });

  Stream<List<MessageEntity>> getMessages({
    required String chatId,
  });
}