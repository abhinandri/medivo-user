
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:user_app/user/domain/entities/ai_message.dart';
import 'package:user_app/user/domain/repositories/ai_repository.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_event.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_state.dart';

class AiBloc extends Bloc<AiEvent, AiState> {
  final AiRepository _repository;

  final List<AiMessage> _messages = [];

  AiBloc({
    required AiRepository repository,
  })  : _repository = repository,
        super(const AiInitial()) {
    on<SendAiMessage>(_onSendMessage);
    on<ClearAiChat>(_onClearChat);
  }

  Future<void> _onSendMessage(
    SendAiMessage event,
    Emitter<AiState> emit,
  ) async {
    final message = event.message.trim();

    if (message.isEmpty) return;

    final userMessage = AiMessage(
      content: message,
      isUser: true,
      createdAt: DateTime.now(),
    );

    _messages.add(userMessage);

    emit(AiLoading(List.unmodifiable(_messages)));

    try {
      // Convert previous messages into API conversation history.
      // Exclude the latest user message because it is sent separately.
      final history = _messages
          .take(_messages.length - 1)
          .map(
            (item) => {
              'role': item.isUser ? 'user' : 'assistant',
              'content': item.content,
            },
          )
          .toList();

      // Keep only the latest 20 history messages.
      final recentHistory = history.length > 20
          ? history.sublist(history.length - 20)
          : history;


          print(
  'AI HISTORY DEBUG: ${recentHistory.map((item) => {
    'role': item['role'],
    'contentLength': item['content']?.length,
  }).toList()}',
);

      final response = await _repository.sendMessage(

        message: message,
        history: recentHistory,
      );

      final aiReply = response['reply'] as String? ?? '';

      if (aiReply.isEmpty) {
        throw Exception('AI returned an empty response');
      }

      _messages.add(
        AiMessage(
          content: aiReply,
          isUser: false,
          createdAt: DateTime.now(),
        ),
      );

      final specialty = response['specialty'] as String?;


      final departmentAvailable =
          response['departmentAvailable'] as bool?;

      final doctorsAvailable =
          response['doctorsAvailable'] as bool?;

     emit(
  AiLoaded(
    messages: List.unmodifiable(_messages),
    suggestedSpecialty: specialty,
    emergency: response['emergency'] == true,
    departmentAvailable: departmentAvailable,
    doctorsAvailable: doctorsAvailable,
  ),
);
    } catch (error) {
      emit(
        AiError(
          message: error.toString(),
          messages: List.unmodifiable(_messages),
        ),
      );
    }
  }

  void _onClearChat(
    ClearAiChat event,
    Emitter<AiState> emit,
  ) {
    _messages.clear();
    emit(const AiInitial());
  }
}
