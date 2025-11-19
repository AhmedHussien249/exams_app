import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';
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
class ExamsViewModel extends Cubit<ExamsStates> {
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

  ExamsViewModel(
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
        _doAddExam(event);
        break;

      case DoLoadAllExamsEvent():
        _doLoadAllExams();
        break;

      case DoLoadExamByIdEvent():
        _doLoadExamById(event.examId);
        break;

      case DoLoadExamsBySubjectEvent():
        _doLoadExamsBySubject(event.subjectId);
        break;

      case DoSelectExamEvent():
        _doSelectExam(event.examId);
        break;

      case DoClearSelectionEvent():
        _doClearSelection();
        break;

      case DoFilterByDateEvent():
        _doFilterByDate(event.startDate, event.endDate);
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
      _doAddExam(event);
    }
  }

  Future<void> _doAddExam(DoAddExamEvent event) async {
    emit(state.copyWith(addExamState: BaseState<ExamEntity>(isLoading: true)));

    try {
      final exam = ExamEntity(
        id: null,
        title: event.title,
        subject: event.subject,
        duration: event.duration,
        numberOfQuestions: event.numberOfQuestions,
        isActive: event.isActive, date: DateTime.now(),
      );

      final result = await _addExamUseCase.invoke(exam);

      emit(state.copyWith(
        addExamState: BaseState<ExamEntity>(
          isLoading: false,
          data: result,
        ),
      ));

      doIntent(DoLoadAllExamsEvent());
      
    } catch (e) {
      emit(state.copyWith(
        addExamState: BaseState<ExamEntity>(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      ));
    }
  }

  Future<void> _doLoadAllExams() async {
    emit(state.copyWith(loadAllExamsState: BaseState<List<ExamEntity>>(isLoading: true)));

    try {
      final result = await _getExamUseCase.invoke();
      
      switch (result) {
        case Success<List<ExamEntity>>():
          emit(state.copyWith(
            loadAllExamsState: BaseState<List<ExamEntity>>(
              isLoading: false,
              data: result.data,
            ),
          ));
        case Failure<List<ExamEntity>>():
          emit(state.copyWith(
            loadAllExamsState: BaseState<List<ExamEntity>>(
              isLoading: false,
              errorMessage: result.exception.toString(),
            ),
          ));
        case Loading<List<ExamEntity>>():
          break;
      }
    } catch (e) {
      emit(state.copyWith(
        loadAllExamsState: BaseState<List<ExamEntity>>(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      ));
    }
  }

  Future<void> _doLoadExamById(String examId) async {
    emit(state.copyWith(loadExamByIdState: BaseState<ExamEntity>(isLoading: true)));

    try {
      final result = await _getExamByIdUseCase.invoke(examId);

      emit(state.copyWith(
        loadExamByIdState: BaseState<ExamEntity>(
          isLoading: false,
          data: result,
        ),
      ));
    } catch (e) {
      emit(state.copyWith(
        loadExamByIdState: BaseState<ExamEntity>(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      ));
    }
  }

  Future<void> _doLoadExamsBySubject(String subjectId) async {
    emit(state.copyWith(loadExamsBySubjectState: BaseState<List<ExamEntity>>(isLoading: true)));

    try {
      final result = await _getExamsBySubjectUseCase.invoke(subjectId);

      switch (result) {
        case Success<List<ExamEntity>>():
          emit(state.copyWith(
            loadExamsBySubjectState: BaseState<List<ExamEntity>>(
              isLoading: false,
              data: result.data,
            ),
          ));
        case Failure<List<ExamEntity>>():
          emit(state.copyWith(
            loadExamsBySubjectState: BaseState<List<ExamEntity>>(
              isLoading: false,
              errorMessage: result.exception.toString(),
            ),
          ));
        case Loading<List<ExamEntity>>():
          break;
      }
    } catch (e) {
      emit(state.copyWith(
        loadExamsBySubjectState: BaseState<List<ExamEntity>>(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      ));
    }
  }

  void _doSelectExam(String examId) {
    print('Exam selected: $examId');
  }

  void _doClearSelection() {
    emit(state.copyWith(
      loadExamByIdState: null,
    ));
  }

  void _doFilterByDate(DateTime startDate, DateTime endDate) {
    print('Filtering exams from $startDate to $endDate');
  }

  @override
  Future<void> close() {
    doIntent(DisposeExams());
    return super.close();
  }
}