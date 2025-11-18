import 'package:exams_app/features/subject_tab/api/model/response/exam_response.dart';

class ExamEntity {
  final String? id;
  final String? title;
  final int? duration;
  final String? subject;
  final int? numberOfQuestions;
  final bool? isActive;
  final DateTime? createdAt;

  ExamEntity({
    this.id,
    this.title,
    this.duration,
    this.subject,
    this.numberOfQuestions,
    this.isActive,
    this.createdAt, required DateTime date,
  });
}

extension ExamEntityToExam on ExamEntity {
  Exam toExam() {
    return Exam(
      id: id ?? "",
      title: title ?? "",
      duration: duration ?? 0,
      subject: subject ?? "",
      numberOfQuestions: numberOfQuestions ?? 0,
      active: isActive ?? false,
      createdAt: createdAt ?? DateTime.now(),
    );
  }
}
