import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/use_cases/get_exam_usecase.dart';
import 'package:exams_app/features/subject_tab/domain/use_cases/add_exam_usecase.dart';
import 'package:exams_app/features/subject_tab/domain/use_cases/get_exam_by_id_usecase.dart';
import 'package:exams_app/features/subject_tab/domain/use_cases/get_exam_by_subjects_usecase.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamsCubit extends Cubit<ExamsStates> {
  final GetExamUseCase _getExamUseCase;
  final AddExamUseCase _addExamUseCase;
  final GetExamByIdUsecase _getExamByIdUseCase;
  final GetExamBySubjectsUseCase _getExamsBySubjectUseCase;

  // --- Controllers and Keys ---
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController numberOfQuestionsController = TextEditingController();

  ExamsCubit(
    this._getExamUseCase,
    this._addExamUseCase,
    this._getExamByIdUseCase,
    this._getExamsBySubjectUseCase,
  ) : super(ExamsStates()) {
    doIntent(InitExams());
  }

  void doIntent(ExamsEvent event) {
    switch (event) {
      case InitExams():
        _addListeners();
        break;

      case DisposeExams():
        _removeListenersAndDispose();
        break;

      case UpdateButtonState():
        _updateButtonState();
        break;

      case ToggleExamDetailsVisibility():
        _toggleExamDetailsVisibility();
        break;

      case ToggleSubjectFilterVisibility():
        _toggleSubjectFilterVisibility();
        break;

      case ValidateAndSubmit():
        _validateAndSubmit();
        break;

      case DoAddExamEvent():
        _addExam(event);
        break;

      case DoLoadAllExamsEvent():
        _loadAllExams();
        break;

      case DoLoadExamByIdEvent():
        _loadExamById(event.examId);
        break;

      case DoLoadExamsBySubjectEvent():
        _loadExamsBySubject(event.subjectId);
        break;

      case DoSelectExamEvent():
        _selectExam(event.examId);
        break;

      case DoClearSelectionEvent():
        _clearSelection();
        break;

      case DoFilterByDateEvent():
        _filterByDate(event.startDate, event.endDate);
        break;
    }
  }

  void _addListeners() {
    titleController.addListener(() => doIntent(UpdateButtonState()));
    subjectController.addListener(() => doIntent(UpdateButtonState()));
    durationController.addListener(() => doIntent(UpdateButtonState()));
    numberOfQuestionsController.addListener(() => doIntent(UpdateButtonState()));
  }

  void _removeListenersAndDispose() {
    titleController.dispose();
    subjectController.dispose();
    durationController.dispose();
    numberOfQuestionsController.dispose();
  }

  void _updateButtonState() {
    final bool allFieldsFilled =
        titleController.text.isNotEmpty &&
        subjectController.text.isNotEmpty &&
        durationController.text.isNotEmpty &&
        numberOfQuestionsController.text.isNotEmpty;

    if (allFieldsFilled != state.isButtonEnabled) {
      emit(state.copyWith(isButtonEnabled: allFieldsFilled));
    }
  }

  void _toggleExamDetailsVisibility() {
    emit(state.copyWith(isExamDetailsVisible: !state.isExamDetailsVisible));
  }

  void _toggleSubjectFilterVisibility() {
    emit(state.copyWith(isSubjectFilterVisible: !state.isSubjectFilterVisible));
  }

  void _validateAndSubmit() {
    if (formKey.currentState?.validate() ?? false) {
      final event = DoAddExamEvent(
        title: titleController.text,
        subject: subjectController.text,
        duration: int.parse(durationController.text),
        numberOfQuestions: int.parse(numberOfQuestionsController.text),
        isActive: true,
      );
      _addExam(event);
    }
  }

  Future<void> _addExam(DoAddExamEvent event) async {
    emit(state.copyWith(
      addExamState: BaseState<ExamEntity>(isLoading: true),
    ));

    final exam = ExamEntity(
      id: null,
      title: event.title,
      subject: event.subject,
      duration: event.duration,
      numberOfQuestions: event.numberOfQuestions,
      isActive: event.isActive,
      date: DateTime.now(),
    );

    final response = await _addExamUseCase.invoke(exam);

    switch (response) {
      case SuccessResponse<ExamEntity>():
        emit(state.copyWith(
          addExamState: BaseState<ExamEntity>(
            isLoading: false,
            data: response.data,
          ),
        ));
        doIntent(DoLoadAllExamsEvent());
      case ErrorResponse<ExamEntity>():
        emit(state.copyWith(
          addExamState: BaseState<ExamEntity>(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ));
    }
  }

  Future<void> _loadAllExams() async {
    emit(state.copyWith(
      loadAllExamsState: BaseState<List<ExamEntity>>(isLoading: true),
    ));

    final response = await _getExamUseCase.invoke();

    switch (response) {
      case SuccessResponse<List<ExamEntity>>():
        emit(state.copyWith(
          loadAllExamsState: BaseState<List<ExamEntity>>(
            isLoading: false,
            data: response.data,
          ),
        ));
      case ErrorResponse<List<ExamEntity>>():
        emit(state.copyWith(
          loadAllExamsState: BaseState<List<ExamEntity>>(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ));
    }
  }

  Future<void> _loadExamById(String examId) async {
    emit(state.copyWith(
      loadExamByIdState: BaseState<ExamEntity>(isLoading: true),
    ));

    final response = await _getExamByIdUseCase.invoke(examId);

    switch (response) {
      case SuccessResponse<ExamEntity>():
        emit(state.copyWith(
          loadExamByIdState: BaseState<ExamEntity>(
            isLoading: false,
            data: response.data,
          ),
        ));
      case ErrorResponse<ExamEntity>():
        emit(state.copyWith(
          loadExamByIdState: BaseState<ExamEntity>(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ));
    }
  }

  Future<void> _loadExamsBySubject(String subjectId) async {
    emit(state.copyWith(
      loadExamsBySubjectState: BaseState<List<ExamEntity>>(isLoading: true),
    ));

    final response = await _getExamsBySubjectUseCase.invoke(subjectId);

    switch (response) {
      case SuccessResponse<List<ExamEntity>>():
        emit(state.copyWith(
          loadExamsBySubjectState: BaseState<List<ExamEntity>>(
            isLoading: false,
            data: response.data,
          ),
        ));
      case ErrorResponse<List<ExamEntity>>():
        emit(state.copyWith(
          loadExamsBySubjectState: BaseState<List<ExamEntity>>(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ));
    }
  }

  void _selectExam(String examId) {
    // يمكن إضافة logic للـ selection هنا
  }

  void _clearSelection() {
    emit(state.copyWith(
      loadExamByIdState: null,
    ));
  }

  void _filterByDate(DateTime startDate, DateTime endDate) {
    // يمكن إضافة logic للـ filtering هنا
  }

  @override
  Future<void> close() {
    doIntent(DisposeExams());
    return super.close();
  }
}