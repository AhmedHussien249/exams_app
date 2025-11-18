// lib/features/subject_tab/presentation/view_model/exams_view_model.dart

import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';
import 'package:exams_app/features/subject_tab/domain/use_cases/get_exam_usecase.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/subject_tab/presentation/view_model/exams_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamsViewModel extends Cubit<ExamsStates> {
  final GetExamUseCase _getExamUseCase;

  // --- Controllers and Keys ---
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController numberOfQuestionsController = TextEditingController();

  ExamsViewModel(this._getExamUseCase) : super(ExamsStates()) {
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
      // TODO: استبدلي بالـ AddExamUseCase لما يبقى جاهز
      await Future.delayed(const Duration(seconds: 2));
      
      final exam = ExamEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        subject: event.subject,
        duration: event.duration,
        numberOfQuestions: event.numberOfQuestions,
        isActive: event.isActive,
        createdAt: DateTime.now(), date:DateTime.now(),
      );

      emit(state.copyWith(
        addExamState: BaseState<ExamEntity>(
          isLoading: false,
          data: exam,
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
          // ممكن نفضل في loading state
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
      // TODO: استبدلي بالـ GetExamByIdUseCase لما يبقى جاهز
      await Future.delayed(const Duration(seconds: 1));
      
      final exam = ExamEntity(
        id: examId,
        title: 'Exam $examId',
        subject: 'Mathematics',
        duration: 120,
        numberOfQuestions: 10,
        isActive: true,
        createdAt: DateTime.now(), date: DateTime.now(),
      );

      emit(state.copyWith(
        loadExamByIdState: BaseState<ExamEntity>(
          isLoading: false,
          data: exam,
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
      // TODO: استبدلي بالـ GetExamsBySubjectUseCase لما يبقى جاهز
      await Future.delayed(const Duration(seconds: 1));
      
      final exams = [
        ExamEntity(
          id: '1',
          title: 'Exam for $subjectId',
          subject: subjectId,
          duration: 90,
          numberOfQuestions: 8,
          isActive: true,
          createdAt: DateTime.now(), date:DateTime.now(),
        ),
      ];

      emit(state.copyWith(
        loadExamsBySubjectState: BaseState<List<ExamEntity>>(
          isLoading: false,
          data: exams,
        ),
      ));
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