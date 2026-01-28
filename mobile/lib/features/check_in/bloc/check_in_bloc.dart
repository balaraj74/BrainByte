import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class CheckInEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartCheckIn extends CheckInEvent {
  final String type; // quick, detailed, crisis

  StartCheckIn({this.type = 'quick'});

  @override
  List<Object?> get props => [type];
}

class SendMessage extends CheckInEvent {
  final String content;

  SendMessage(this.content);

  @override
  List<Object?> get props => [content];
}

class SelectOption extends CheckInEvent {
  final String optionId;
  final int optionValue;

  SelectOption({required this.optionId, required this.optionValue});

  @override
  List<Object?> get props => [optionId, optionValue];
}

class SubmitMoodScore extends CheckInEvent {
  final int score;

  SubmitMoodScore(this.score);

  @override
  List<Object?> get props => [score];
}

class EndCheckIn extends CheckInEvent {}

// States
abstract class CheckInState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CheckInInitial extends CheckInState {}

class CheckInLoading extends CheckInState {}

class CheckInActive extends CheckInState {
  final String sessionId;
  final List<Message> messages;
  final double progress;
  final int riskLevel; // 0-3
  final bool isCrisisDetected;

  CheckInActive({
    required this.sessionId,
    required this.messages,
    this.progress = 0.0,
    this.riskLevel = 0,
    this.isCrisisDetected = false,
  });

  @override
  List<Object?> get props => [
        sessionId,
        messages,
        progress,
        riskLevel,
        isCrisisDetected,
      ];

  CheckInActive copyWith({
    String? sessionId,
    List<Message>? messages,
    double? progress,
    int? riskLevel,
    bool? isCrisisDetected,
  }) {
    return CheckInActive(
      sessionId: sessionId ?? this.sessionId,
      messages: messages ?? this.messages,
      progress: progress ?? this.progress,
      riskLevel: riskLevel ?? this.riskLevel,
      isCrisisDetected: isCrisisDetected ?? this.isCrisisDetected,
    );
  }
}

class CheckInCompleted extends CheckInState {
  final String sessionId;
  final int mwiScore;
  final String riskLevel;
  final List<String> recommendations;

  CheckInCompleted({
    required this.sessionId,
    required this.mwiScore,
    required this.riskLevel,
    required this.recommendations,
  });

  @override
  List<Object?> get props => [sessionId, mwiScore, riskLevel, recommendations];
}

class CheckInCrisis extends CheckInState {
  final String sessionId;
  final List<Map<String, String>> helplines;

  CheckInCrisis({
    required this.sessionId,
    required this.helplines,
  });

  @override
  List<Object?> get props => [sessionId, helplines];
}

class CheckInError extends CheckInState {
  final String message;

  CheckInError(this.message);

  @override
  List<Object?> get props => [message];
}

// Models
class Message {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final List<MessageOption>? options;
  final String? sentiment;

  Message({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.options,
    this.sentiment,
  });
}

class MessageOption {
  final String id;
  final String label;
  final int value;

  MessageOption({
    required this.id,
    required this.label,
    required this.value,
  });
}

// Bloc
class CheckInBloc extends Bloc<CheckInEvent, CheckInState> {
  CheckInBloc() : super(CheckInInitial()) {
    on<StartCheckIn>(_onStart);
    on<SendMessage>(_onSendMessage);
    on<SelectOption>(_onSelectOption);
    on<SubmitMoodScore>(_onSubmitMoodScore);
    on<EndCheckIn>(_onEnd);
  }

  Future<void> _onStart(
    StartCheckIn event,
    Emitter<CheckInState> emit,
  ) async {
    emit(CheckInLoading());

    try {
      // TODO: Call API to start session
      final sessionId = 'session_${DateTime.now().millisecondsSinceEpoch}';

      final welcomeMessage = Message(
        id: 'msg_1',
        content: "Hey! 👋 I'm here to check in with you. How are you feeling right now?",
        isUser: false,
        timestamp: DateTime.now(),
        options: [
          MessageOption(id: 'great', label: '😊 Great', value: 1),
          MessageOption(id: 'okay', label: '😐 Okay', value: 2),
          MessageOption(id: 'notgood', label: '😔 Not so good', value: 3),
          MessageOption(id: 'struggling', label: '😢 Struggling', value: 4),
        ],
      );

      emit(CheckInActive(
        sessionId: sessionId,
        messages: [welcomeMessage],
        progress: 0.1,
      ));
    } catch (e) {
      emit(CheckInError(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<CheckInState> emit,
  ) async {
    final currentState = state;
    if (currentState is CheckInActive) {
      // Add user message
      final userMessage = Message(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        content: event.content,
        isUser: true,
        timestamp: DateTime.now(),
      );

      final updatedMessages = [...currentState.messages, userMessage];
      emit(currentState.copyWith(messages: updatedMessages));

      // TODO: Call AI API and get response
      // For now, add a placeholder response
      await Future.delayed(const Duration(milliseconds: 800));

      final aiMessage = Message(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        content: "Thank you for sharing that with me. 💙",
        isUser: false,
        timestamp: DateTime.now(),
      );

      emit(currentState.copyWith(
        messages: [...updatedMessages, aiMessage],
        progress: currentState.progress + 0.1,
      ));
    }
  }

  Future<void> _onSelectOption(
    SelectOption event,
    Emitter<CheckInState> emit,
  ) async {
    // Similar to send message but with option data
    final currentState = state;
    if (currentState is CheckInActive) {
      // Check for crisis indicators
      if (event.optionValue >= 4) {
        // High risk detected
        emit(currentState.copyWith(riskLevel: 2));
      }
    }
  }

  void _onSubmitMoodScore(
    SubmitMoodScore event,
    Emitter<CheckInState> emit,
  ) {
    final currentState = state;
    if (currentState is CheckInActive) {
      if (event.score <= 2) {
        // Very low - potential crisis
        emit(currentState.copyWith(
          riskLevel: 3,
          isCrisisDetected: true,
        ));
      }
    }
  }

  void _onEnd(
    EndCheckIn event,
    Emitter<CheckInState> emit,
  ) {
    final currentState = state;
    if (currentState is CheckInActive) {
      emit(CheckInCompleted(
        sessionId: currentState.sessionId,
        mwiScore: 72,
        riskLevel: 'low',
        recommendations: [
          'Try the 4-7-8 breathing exercise',
          'Consider journaling before bed',
        ],
      ));
    }
  }
}
