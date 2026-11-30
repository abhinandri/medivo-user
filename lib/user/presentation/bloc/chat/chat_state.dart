import 'package:equatable/equatable.dart';

import '../../../domain/entities/message_entity.dart';

class ChatState extends Equatable {
  final bool isLoading;
  final List<MessageEntity> messages;
  final String? errorMessage;

  const ChatState({
    this.isLoading = false,
    this.messages = const [],
    this.errorMessage,
  });

  ChatState copyWith({
    bool? isLoading,
    List<MessageEntity>? messages,
    String? errorMessage,
  }) {
    return ChatState(
      isLoading: isLoading ?? this.isLoading,
      messages: messages ?? this.messages,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        messages,
        errorMessage,
      ];
}