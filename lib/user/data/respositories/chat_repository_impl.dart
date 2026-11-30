import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../data_resources/chat_remote_datasource.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDatasource remoteDatasource;

  ChatRepositoryImpl(this.remoteDatasource);

  @override
  Future<void> sendMessage({
    required String chatId,
    required String userId,
    required String doctorId,
    required MessageEntity message,
  }) async {
    final model = MessageModel(
      messageId: message.messageId,
      senderId: message.senderId,
      receiverId: message.receiverId,
      message: message.message,
      createdAt: message.createdAt,
      type: message.type,
    );

    await remoteDatasource.sendMessage(
      chatId: chatId,
      userId: userId,
      doctorId: doctorId,
      message: model,
    );
  }

  @override
  Stream<List<MessageEntity>> getMessages({
    required String chatId,
  }) {
    return remoteDatasource.getMessages(
      chatId: chatId,
    );
  }
}