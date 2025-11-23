import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/config/base_response/base_response.dart';

@injectable 
class GetExamBySubjectsUseCase {
  final ExamRepository examRepository; 
  GetExamBySubjectsUseCase(this.examRepository);

  Future<BaseResponse<List<ExamEntity>>> invoke(
    String subject, {
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final result = await examRepository.getExamsBySubject(
        subject,
        page: page,
        perPage: perPage,
      );
      return SuccessResponse(data: result);
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }
}