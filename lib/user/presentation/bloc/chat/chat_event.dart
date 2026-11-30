import 'package:equatable/equatable.dart';
import 'package:user_app/user/domain/entities/message_entity.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class FetchMessagesEvent extends ChatEvent {
  final String chatId;

  const FetchMessagesEvent({
    required this.chatId,
  });

  @override
  List<Object?> get props => [chatId];
}

class SendMessageEvent extends ChatEvent {
  final String chatId;
  final String userId;
  final String doctorId;
  final String message;

  const SendMessageEvent({
    required this.chatId,
    required this.userId,
    required this.doctorId,
    required this.message,
  });

  @override
  List<Object?> get props => [
        chatId,
        userId,
        doctorId,
        message,
      ];
}




class MessagesUpdatedEvent extends ChatEvent {
  final List<MessageEntity> messages;

  const MessagesUpdatedEvent(this.messages);

  @override
  List<Object?> get props => [messages];
}

class MessagesErrorEvent extends ChatEvent {
  final String error;

  const MessagesErrorEvent(this.error);

  @override
  List<Object?> get props => [error];
}