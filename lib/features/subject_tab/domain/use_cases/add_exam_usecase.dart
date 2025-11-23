import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/config/base_response/base_response.dart';

@injectable
class AddExamUseCase {
  final ExamRepository examRepository;
  AddExamUseCase(this.examRepository);

  Future<BaseResponse<ExamEntity>> invoke(ExamEntity exam) async {
    try {
      final result = await examRepository.addExam(exam);
      return SuccessResponse(data: result);
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }
}