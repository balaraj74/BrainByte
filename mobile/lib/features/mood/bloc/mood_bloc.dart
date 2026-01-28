import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class MoodEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMoodHistory extends MoodEvent {
  final int days;

  LoadMoodHistory({this.days = 30});

  @override
  List<Object?> get props => [days];
}

class LogMood extends MoodEvent {
  final int moodScore;
  final List<String> emotions;
  final String? note;

  LogMood({
    required this.moodScore,
    required this.emotions,
    this.note,
  });

  @override
  List<Object?> get props => [moodScore, emotions, note];
}

// States
abstract class MoodState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MoodInitial extends MoodState {}

class MoodLoading extends MoodState {}

class MoodLoaded extends MoodState {
  final List<MoodEntry> entries;
  final MoodTrends trends;

  MoodLoaded({required this.entries, required this.trends});

  @override
  List<Object?> get props => [entries, trends];
}

class MoodLogged extends MoodState {
  final MoodEntry entry;

  MoodLogged(this.entry);

  @override
  List<Object?> get props => [entry];
}

class MoodError extends MoodState {
  final String message;

  MoodError(this.message);

  @override
  List<Object?> get props => [message];
}

// Models
class MoodEntry {
  final String id;
  final int moodScore;
  final List<String> emotions;
  final String? note;
  final DateTime timestamp;

  MoodEntry({
    required this.id,
    required this.moodScore,
    required this.emotions,
    this.note,
    required this.timestamp,
  });
}

class MoodTrends {
  final double averageMood;
  final String trendDirection; // improving, declining, stable
  final List<String> dominantEmotions;
  final String bestDay;

  MoodTrends({
    required this.averageMood,
    required this.trendDirection,
    required this.dominantEmotions,
    required this.bestDay,
  });
}

// Bloc
class MoodBloc extends Bloc<MoodEvent, MoodState> {
  MoodBloc() : super(MoodInitial()) {
    on<LoadMoodHistory>(_onLoadHistory);
    on<LogMood>(_onLogMood);
  }

  Future<void> _onLoadHistory(
    LoadMoodHistory event,
    Emitter<MoodState> emit,
  ) async {
    emit(MoodLoading());

    try {
      // TODO: Load from database
      await Future.delayed(const Duration(milliseconds: 500));

      final entries = [
        MoodEntry(
          id: '1',
          moodScore: 4,
          emotions: ['happy', 'calm'],
          note: 'Feeling good today!',
          timestamp: DateTime.now(),
        ),
        MoodEntry(
          id: '2',
          moodScore: 2,
          emotions: ['stressed', 'tired'],
          note: 'Exam stress',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];

      final trends = MoodTrends(
        averageMood: 3.5,
        trendDirection: 'improving',
        dominantEmotions: ['tired', 'stressed'],
        bestDay: 'Monday',
      );

      emit(MoodLoaded(entries: entries, trends: trends));
    } catch (e) {
      emit(MoodError(e.toString()));
    }
  }

  Future<void> _onLogMood(
    LogMood event,
    Emitter<MoodState> emit,
  ) async {
    try {
      // TODO: Save to database
      final entry = MoodEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        moodScore: event.moodScore,
        emotions: event.emotions,
        note: event.note,
        timestamp: DateTime.now(),
      );

      emit(MoodLogged(entry));
    } catch (e) {
      emit(MoodError(e.toString()));
    }
  }
}
