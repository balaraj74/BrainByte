import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

class OnboardingStarted extends OnboardingEvent {}

class AgeGroupSelected extends OnboardingEvent {
  final String ageGroup;

  const AgeGroupSelected(this.ageGroup);

  @override
  List<Object?> get props => [ageGroup];
}

class ConsentAgreed extends OnboardingEvent {
  final bool agreedToTerms;
  final bool agreedToPrivacy;

  const ConsentAgreed({
    required this.agreedToTerms,
    required this.agreedToPrivacy,
  });

  @override
  List<Object?> get props => [agreedToTerms, agreedToPrivacy];
}

class OnboardingCompleted extends OnboardingEvent {}

// States
abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object?> get props => [];
}

class OnboardingInitial extends OnboardingState {}

class OnboardingInProgress extends OnboardingState {
  final String? selectedAgeGroup;
  final bool agreedToTerms;
  final bool agreedToPrivacy;
  final int currentStep;

  const OnboardingInProgress({
    this.selectedAgeGroup,
    this.agreedToTerms = false,
    this.agreedToPrivacy = false,
    this.currentStep = 0,
  });

  @override
  List<Object?> get props => [
        selectedAgeGroup,
        agreedToTerms,
        agreedToPrivacy,
        currentStep,
      ];

  OnboardingInProgress copyWith({
    String? selectedAgeGroup,
    bool? agreedToTerms,
    bool? agreedToPrivacy,
    int? currentStep,
  }) {
    return OnboardingInProgress(
      selectedAgeGroup: selectedAgeGroup ?? this.selectedAgeGroup,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
      agreedToPrivacy: agreedToPrivacy ?? this.agreedToPrivacy,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}

class OnboardingComplete extends OnboardingState {
  final String userId;
  final String ageGroup;

  const OnboardingComplete({
    required this.userId,
    required this.ageGroup,
  });

  @override
  List<Object?> get props => [userId, ageGroup];
}

class OnboardingError extends OnboardingState {
  final String message;

  const OnboardingError(this.message);

  @override
  List<Object?> get props => [message];
}

// Bloc
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(OnboardingInitial()) {
    on<OnboardingStarted>(_onStarted);
    on<AgeGroupSelected>(_onAgeGroupSelected);
    on<ConsentAgreed>(_onConsentAgreed);
    on<OnboardingCompleted>(_onCompleted);
  }

  void _onStarted(
    OnboardingStarted event,
    Emitter<OnboardingState> emit,
  ) {
    emit(const OnboardingInProgress());
  }

  void _onAgeGroupSelected(
    AgeGroupSelected event,
    Emitter<OnboardingState> emit,
  ) {
    final currentState = state;
    if (currentState is OnboardingInProgress) {
      emit(currentState.copyWith(
        selectedAgeGroup: event.ageGroup,
        currentStep: 1,
      ));
    }
  }

  void _onConsentAgreed(
    ConsentAgreed event,
    Emitter<OnboardingState> emit,
  ) {
    final currentState = state;
    if (currentState is OnboardingInProgress) {
      emit(currentState.copyWith(
        agreedToTerms: event.agreedToTerms,
        agreedToPrivacy: event.agreedToPrivacy,
        currentStep: 2,
      ));
    }
  }

  Future<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    final currentState = state;
    if (currentState is OnboardingInProgress) {
      // Generate anonymous user ID
      // TODO: Implement actual user creation via API
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      
      emit(OnboardingComplete(
        userId: userId,
        ageGroup: currentState.selectedAgeGroup ?? '18-21',
      ));
    }
  }
}
