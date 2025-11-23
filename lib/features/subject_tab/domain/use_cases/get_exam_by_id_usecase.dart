import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/config/base_response/base_response.dart';

@injectable 
class GetExamByIdUsecase {
  final ExamRepository examRepository; 
  GetExamByIdUsecase(this.examRepository);

  Future<BaseResponse<ExamEntity>> invoke(String id) async {
    try {
      final result = await examRepository.getExamById(id);
      return SuccessResponse(data: result);
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }
}