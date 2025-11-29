import 'dart:async';
import 'dart:developer';

import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/domain/use_case/get_questions_use_case.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_events.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_states.dart';
import 'package:exams_app/features/results/data/mappers/exam_result_mapper.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class QuestionsViewModel extends Cubit<QuestionsStates> {
  final GetQuestionsUseCase _getQuestionsUseCase;
  final AppPreferences _appPreferences;

  Timer? _timer;
  final PageController pageController = PageController();

  QuestionsViewModel(this._getQuestionsUseCase, this._appPreferences)
    : super(QuestionsStates()) {
    doIntent(InitQuestions());
  }

  void doIntent(QuestionsEvents event) {
    switch (event) {
      case InitQuestions():
        _init();
      case DisposeQuestions():
        _dispose();
      case LoadExamEvent(examId: final id):
        _loadExam(id);
      case TimerTick():
        _handleTimerTick();
      case PageChangedEvent(page: final p):
        _onPageChanged(p);
      case NextPageEvent():
        _nextPage();
      case PrevPageEvent():
        _prevPage();
      case AnswerQuestionEvent():
        _answerQuestion(event);
      case SubmitExamEvent():
        _submitExam();
    }
  }

  void _init() {
    pageController.addListener(() {
      doIntent(PageChangedEvent(pageController.page?.round() ?? 0));
    });
  }

  void _dispose() {
    _timer?.cancel();
    pageController.dispose();
  }

  Future<void> _loadExam(String examId) async {
    emit(state.copyWith(examState: BaseState(isLoading: true)));

    final response = await _getQuestionsUseCase.call(examId: examId);

    switch (response) {
      case SuccessResponse<QuestionsDataEntity>():
        final data = response.data;
        final totalSeconds = data.durationInMinutes * 60;
        emit(
          state.copyWith(
            examState: BaseState(isLoading: false, data: data),
            questions: data.questions,
            timeLeftInSeconds: totalSeconds,
            timerText: _formatTime(totalSeconds),
            isLastPage: data.questions.length <= 1,
          ),
        );
        _startTimer();
      case ErrorResponse<QuestionsDataEntity>():
        emit(
          state.copyWith(
            examState: BaseState(
              isLoading: false,
              errorMessage: response.errorMessage,
            ),
          ),
        );
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      doIntent(TimerTick());
    });
  }

  void _handleTimerTick() {
    if (state.timeLeftInSeconds > 0) {
      final newTime = state.timeLeftInSeconds - 1;
      emit(
        state.copyWith(
          timeLeftInSeconds: newTime,
          timerText: _formatTime(newTime),
        ),
      );
    } else {
      _timer?.cancel();
      if (state.submitState == null) {
        doIntent(SubmitExamEvent());
      }
    }
  }

  String _formatTime(int seconds) {
    final min = (seconds / 60).floor().toString().padLeft(2, '0');
    final sec = (seconds % 60).toString().padLeft(2, '0');
    return "$min:$sec";
  }

  void _onPageChanged(int page) {
    if (page == state.currentPage) return;
    emit(
      state.copyWith(
        currentPage: page,
        isFirstPage: page == 0,
        isLastPage: page == state.questions.length - 1,
      ),
    );
  }

  void _nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void _prevPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  void _answerQuestion(AnswerQuestionEvent event) {
    final question = state.questions.firstWhere(
      (q) => q.id == event.questionId,
    );

    final selectedKey = question.answerKeys[event.answerIndex];
    final newAnswers = Map<String, String?>.from(state.userAnswers);

    newAnswers[event.questionId] = selectedKey;

    emit(state.copyWith(userAnswers: newAnswers));
  }

  void _submitExam() {
    _timer?.cancel();
    if (state.submitState != null) return;

    log("Submitting Exam. Answers: ${state.userAnswers}", name: "QuestionsVM");

    int correct = 0;
    List<CachedQuestionResult> cachedQuestions = [];
    for (final question in state.questions) {
      final userAnswerKey = state.userAnswers[question.id];
      String selectedAnswerText = "";
      if (userAnswerKey != null) {
        int keyIndex = question.answerKeys.indexOf(userAnswerKey);
        if (keyIndex != -1 && keyIndex < question.options.length) {
          selectedAnswerText = question.options[keyIndex];
        }
      }
      String correctAnswerText = "";
      int correctIndex = question.answerKeys.indexOf(question.correctKey);
      if (correctIndex != -1 && correctIndex < question.options.length) {
        correctAnswerText = question.options[correctIndex];
      }

      bool isCorrect = (userAnswerKey == question.correctKey);
      if (isCorrect) {
        correct++;
      }
      cachedQuestions.add(
        CachedQuestionResult(
          questionText: question.questionText,
          options: question.options,
          selectedAnswer: selectedAnswerText,
          correctAnswer: correctAnswerText,
          isCorrect: isCorrect,
        ),
      );
    }

    final total = state.questions.length;
    final incorrect = total - correct;
    final scorePercent = total == 0 ? 0 : ((correct / total) * 100).toInt();
    String examTitle = state.examState?.data?.examTitle ?? "Unknown Exam";
    final currentUserId = _appPreferences.getUserId();

    final cachedResult = CachedExamResult(
      userId: currentUserId ?? '',
      examId: state.examState?.data?.id ?? 'unknown',
      examTitle: examTitle,
      date: DateFormat('dd/MM/yyyy - HH:mm').format(DateTime.now()),
      duration: state.examState?.data?.durationInMinutes ?? 0,
      score: scorePercent,
      totalQuestions: total,
      correctAnswersCount: correct,
      questions: cachedQuestions,
    );

    if (currentUserId == null || currentUserId.isEmpty) {
      log(
        "Error: User ID is null or empty. Cannot save exam result.",
        name: "QuestionsViewModel",
      );
    } else {
      log(
        "Saving Exam for User ID: $currentUserId",
        name: "QuestionsViewModel",
      );
      _appPreferences.saveExamResult(cachedResult);
    }

    final result = QuestionsResult(
      scorePercentage: scorePercent,
      correctAnswers: correct,
      incorrectAnswers: incorrect,
      resultEntity: cachedResult.toEntity(),
    );

    emit(
      state.copyWith(submitState: BaseState(isLoading: false, data: result)),
    );
  }

  @override
  Future<void> close() {
    doIntent(DisposeQuestions());
    return super.close();
  }
}
