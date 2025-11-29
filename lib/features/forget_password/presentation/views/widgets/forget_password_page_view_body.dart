import 'package:exams_app/features/forget_password/presentation/views/widgets/email_verification_screen_body.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/forget_password_screen_body.dart';
import 'package:exams_app/features/forget_password/presentation/views/widgets/reset_password_screen_body.dart';
import 'package:flutter/material.dart';

class ForgetPasswordPageViewBody extends StatefulWidget {
  const ForgetPasswordPageViewBody({super.key});

  @override
  State<ForgetPasswordPageViewBody> createState() =>
      _ForgetPasswordPageViewBodyState();
}

class _ForgetPasswordPageViewBodyState
    extends State<ForgetPasswordPageViewBody> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.animateToPage(
        _currentPage - 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView(
          controller: _pageController,
          onPageChanged: (int page) {
            setState(() {
              _currentPage = page;
            });
          },
          children: [
            ForgetPasswordScreenBody(onNext: _nextPage),
            EmailVerificationScreenBody(
              onNext: _nextPage,
              onBack: _previousPage,
            ),
            ResetPasswordScreenBody(onBack: _previousPage),
          ],
        ),
      ],
    );
  }
}
