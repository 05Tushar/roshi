import '../../../../../core/domain/models/exercise_model.dart';
import '../../../../../core/domain/models/workout_session_details_model.dart';
import '../../../../../core/domain/models/workout_session_model.dart';

class WorkoutLoggerState {
  const WorkoutLoggerState({
    required this.isLoading,
    required this.isSaving,
    required this.catalog,
    this.activeSession,
    this.sessionDetails,
    this.errorMessage,
    this.infoMessage,
  });

  factory WorkoutLoggerState.initial() {
    return const WorkoutLoggerState(
      isLoading: true,
      isSaving: false,
      catalog: <ExerciseModel>[],
    );
  }

  final bool isLoading;
  final bool isSaving;
  final WorkoutSessionModel? activeSession;
  final WorkoutSessionDetailsModel? sessionDetails;
  final List<ExerciseModel> catalog;
  final String? errorMessage;
  final String? infoMessage;

  bool get hasActiveSession => activeSession != null;

  WorkoutLoggerState copyWith({
    bool? isLoading,
    bool? isSaving,
    WorkoutSessionModel? activeSession,
    WorkoutSessionDetailsModel? sessionDetails,
    List<ExerciseModel>? catalog,
    String? errorMessage,
    String? infoMessage,
    bool clearActiveSession = false,
    bool clearSessionDetails = false,
    bool clearErrorMessage = false,
    bool clearInfoMessage = false,
  }) {
    return WorkoutLoggerState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      activeSession:
          clearActiveSession ? null : (activeSession ?? this.activeSession),
      sessionDetails:
          clearSessionDetails ? null : (sessionDetails ?? this.sessionDetails),
      catalog: catalog ?? this.catalog,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      infoMessage: clearInfoMessage ? null : (infoMessage ?? this.infoMessage),
    );
  }
}
