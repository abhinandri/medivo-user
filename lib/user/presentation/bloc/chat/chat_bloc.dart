import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/get_message.dart';

import '../../../domain/entities/message_entity.dart';
import '../../../domain/usecases/send_message.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendMessage sendMessage;
  final GetMessages getMessages;

  StreamSubscription<List<MessageEntity>>? _messagesSubscription;

  ChatBloc({
    required this.sendMessage,
    required this.getMessages,
  }) : super(const ChatState()) {
    on<FetchMessagesEvent>(_onFetchMessages);
    on<SendMessageEvent>(_onSendMessage);

    on<MessagesUpdatedEvent>(_onMessagesUpdated);
    on<MessagesErrorEvent>(_onMessagesError);
  }

  Future<void> _onFetchMessages(
    FetchMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );

    await _messagesSubscription?.cancel();

    _messagesSubscription = getMessages(
      chatId: event.chatId,
    ).listen(
      (messages) {
        add(
          MessagesUpdatedEvent(messages),
        );
      },
      onError: (error) {
        add(
          MessagesErrorEvent(error.toString()),
        );
      },
    );
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      final message = MessageEntity(
        messageId: '',
        senderId: event.userId,
        receiverId: event.doctorId,
        message: event.message,
        createdAt: DateTime.now(),
        type: 'text',
      );

      await sendMessage(
        chatId: event.chatId,
        userId: event.userId,
        doctorId: event.doctorId,
        message: message,
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onMessagesUpdated(
    MessagesUpdatedEvent event,
    Emitter<ChatState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        messages: event.messages,
        errorMessage: null,
      ),
    );
  }

  void _onMessagesError(
    MessagesErrorEvent event,
    Emitter<ChatState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        errorMessage: event.error,
      ),
    );
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}