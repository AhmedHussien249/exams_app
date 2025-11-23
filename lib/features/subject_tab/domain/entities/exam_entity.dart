import 'package:exams_app/features/subject_tab/data/model/exam_dto.dart';

class ExamEntity {
  final String? id;
  final String? title;
  final int? duration;
  final String? subject;
  final int? numberOfQuestions;
  final bool? isActive;
  final DateTime? date;

  ExamEntity({
    this.id,
    this.title,
    this.duration,
    this.subject,
    this.numberOfQuestions,
    this.isActive,
    required this.date, 
  });
}

extension ExamEntityToExam on ExamEntity {
  ExamDto toDto() {
    return ExamDto(
      id: id ?? "",
      title: title ?? "",
      duration: duration ?? 0,
      subject: subject ?? "",
      numberOfQuestions: numberOfQuestions ?? 0,
      active: isActive ?? false,
      createdAt: DateTime.now(),
    );
  }
}