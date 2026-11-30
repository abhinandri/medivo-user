
import 'package:equatable/equatable.dart';
import 'package:user_app/user/domain/entities/ai_message.dart';

abstract class AiState extends Equatable {
  const AiState();

  @override
  List<Object?> get props => [];
}

class AiInitial extends AiState {
  const AiInitial();
}

class AiLoading extends AiState {
  final List<AiMessage> messages;

  const AiLoading(this.messages);

  @override
  List<Object?> get props => [messages];
}


class AiLoaded extends AiState {
  final List<AiMessage> messages;
  final String? suggestedSpecialty;
  final bool emergency;
  final bool? departmentAvailable;
  final bool? doctorsAvailable;

  const AiLoaded({
    required this.messages,
    this.suggestedSpecialty,
    this.emergency = false,
    this.departmentAvailable,
    this.doctorsAvailable,
  });

  @override
  List<Object?> get props => [
        messages,
        suggestedSpecialty,
        emergency,
        departmentAvailable,
        doctorsAvailable,
      ];
}


class AiError extends AiState {
  final String message;
  final List<AiMessage> messages;

  const AiError({
    required this.message,
    required this.messages,
  });

  @override
  List<Object?> get props => [message, messages];
}
