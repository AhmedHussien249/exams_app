// lib/features/subject_tab/presentation/view_model/exams_events.dart

sealed class ExamsEvent {}

/// Event to initialize exams controllers and listeners
class InitExams extends ExamsEvent {}

/// Event to dispose exams controllers
class DisposeExams extends ExamsEvent {}

/// Event to toggle exam details visibility
class ToggleExamDetailsVisibility extends ExamsEvent {}

/// Event to toggle subject filter visibility  
class ToggleSubjectFilterVisibility extends ExamsEvent {}

/// Event to validate form and trigger API call for adding exam
class ValidateAndSubmit extends ExamsEvent {}

/// Internal event to update button state based on form fields
class UpdateButtonState extends ExamsEvent {}

/// The original event, now triggered by ValidateAndSubmit
class DoAddExamEvent extends ExamsEvent {
  final String title;
  final String subject;
  final int duration;
  final int numberOfQuestions;
  final bool isActive;

  DoAddExamEvent({
    required this.title,
    required this.subject,
    required this.duration,
    required this.numberOfQuestions,
    required this.isActive,
  });
}

/// Event to load all exams
class DoLoadAllExamsEvent extends ExamsEvent {}

/// Event to load exam by ID
class DoLoadExamByIdEvent extends ExamsEvent {
  final String examId;
  
  DoLoadExamByIdEvent(this.examId);
}

/// Event to load exams by subject
class DoLoadExamsBySubjectEvent extends ExamsEvent {
  final String subjectId;
  
  DoLoadExamsBySubjectEvent(this.subjectId);
}

/// Event to select an exam for viewing details
class DoSelectExamEvent extends ExamsEvent {
  final String examId;
  
  DoSelectExamEvent(this.examId);
}

/// Event to clear current selection
class DoClearSelectionEvent extends ExamsEvent {}

/// Event to filter exams by date range
class DoFilterByDateEvent extends ExamsEvent {
  final DateTime startDate;
  final DateTime endDate;
  
  DoFilterByDateEvent({
    required this.startDate,
    required this.endDate,
  });
}