import 'dart:async';

import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/exam_app_bar.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/exam_navigation_button.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/question_page_view.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/question_progress_indicator.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/time_out_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

enum QuestionType { singleChoice, multiChoice }

class Question {
  final String id;
  final String questionText;
  final List<String> options;
  final QuestionType type;

  Question({
    required this.id,
    required this.questionText,
    required this.options,
    required this.type,
  });
}

// --- 4. شاشة الامتحان (الواجهة) ---

class ExamScreen extends StatelessWidget {
  const ExamScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const _ExamScreenBody();
  }
}

class _ExamScreenBody extends StatefulWidget {
  const _ExamScreenBody({Key? key}) : super(key: key);

  @override
  State<_ExamScreenBody> createState() => _ExamScreenBodyState();
}

class _ExamScreenBodyState extends State<_ExamScreenBody> {
  Timer? _timer;
  final PageController pageController = PageController();

  // --- إدارة الحالة المحلية (بدلاً من Cubit) ---
  bool isLoading = true;
  List<Question> questions = [];
  int currentPage = 0;
  Map<String, dynamic> userAnswers = {}; // <QuestionID, Answer>
  int timeLeftInSeconds = 0;
  String timerText = "";
  // ---

  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page?.round() ?? 0;
      });
    });
    loadExam();
  }

  @override
  void dispose() {
    _timer?.cancel();
    pageController.dispose();
    super.dispose();
  }

  // --- منطق الحالة (State Logic) ---

  void loadExam() {
    setState(() {
      isLoading = true;
    });

    // بيانات وهمية للامتحان
    final mockQuestions = [
      Question(
        id: "q1",
        questionText: AppStrings.selectTheCorrectlysentence,
        options: [
          "It's going to rain today.",
          "Its going to rain today.",
          "Its' going to rain today.",
          "It s going to rain today."
        ],
        type: QuestionType.singleChoice,
      ),
      Question(
        id: "q2",
        questionText: "Which of the following are planets? (Select all that apply)",
        options: ["Earth", "Moon", "Mars", "Sun"],
        type: QuestionType.multiChoice,
      ),
      Question(
        id: "q3",
        questionText: "What is 2 + 2?",
        options: ["3", "4", "5", "6"],
        type: QuestionType.singleChoice,
      ),
    ];

    const examDurationInMinutes = 25;
    final totalSeconds = examDurationInMinutes * 60;

    setState(() {
      isLoading = false;
      questions = mockQuestions;
      timeLeftInSeconds = totalSeconds;
      timerText = _formatTime(totalSeconds);
    });
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeftInSeconds > 0) {
        setState(() {
          timeLeftInSeconds = timeLeftInSeconds - 1;
          timerText = _formatTime(timeLeftInSeconds);
        });
      } else {
        _timer?.cancel();
        _showTimeoutDialog(context);
      }
    });
  }

  String _formatTime(int seconds) {
    final min = (seconds / 60).floor().toString().padLeft(2, '0');
    final sec = (seconds % 60).toString().padLeft(2, '0');
    return "$min:$sec";
  }

  void answerQuestion(String questionId, dynamic answer) {
    final question = questions.firstWhere((q) => q.id == questionId);

    setState(() {
      if (question.type == QuestionType.singleChoice) {
        userAnswers[questionId] = answer;
      } else if (question.type == QuestionType.multiChoice) {
        final currentList = List<int>.from(userAnswers[questionId] ?? []);
        final optionIndex = answer as int;
        if (currentList.contains(optionIndex)) {
          currentList.remove(optionIndex);
        } else {
          currentList.add(optionIndex);
        }
        userAnswers[questionId] = currentList;
      }
    });
  }

  void nextPage() {
    if (currentPage < questions.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void prevPage() {
    if (currentPage > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void submitExam() {
    _timer?.cancel();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Exam Finished! Calculating score...")),
    );
    context.goNamed(Routes.homeName);
  }

  // --- نهاية منطق الحالة ---

  void _showTimeoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => TimeoutDialog(
        onViewScore: () {
          Navigator.of(dialogContext).pop();
          submitExam();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // --- 1. استخدام ExamAppBar ---
      appBar: ExamAppBar(
        timerText: timerText,
        timeLeftInSeconds: timeLeftInSeconds,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  verticalSpace(16),
                  // --- 2. استخدام QuestionProgressIndicator ---
                  QuestionProgressIndicator(
                    currentPage: currentPage,
                    totalQuestions: questions.length,
                  ),
                  verticalSpace(24),
                  // --- 3. استخدام QuestionPageView ---
                  QuestionPageView(
                    pageController: pageController,
                    questions: questions,
                    userAnswers: userAnswers,
                    onAnswerSelected: answerQuestion,
                  ),
                  verticalSpace(24),
                  // --- 4. استخدام ExamNavigationButtons ---
                  ExamNavigationButtons(
                    currentPage: currentPage,
                    totalQuestions: questions.length,
                    onPrevPage: prevPage,
                    onNextOrSubmit: () {
                      if (currentPage == questions.length - 1) {
                        submitExam();
                      } else {
                        nextPage();
                      }
                    },
                  ),
                  verticalSpace(32),
                ],
              ),
            ),
    );
  }
}