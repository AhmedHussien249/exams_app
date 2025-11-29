import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/questions/data/data_source/questions_remote_datasource_contract.dart';
import 'package:exams_app/features/questions/data/models/questions_response.dart'
    as api;
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/domain/entities/question_entity.dart';
import 'package:exams_app/features/questions/domain/repo/questions_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: QuestionsRepoContract)
class QuestionsRepoImpl implements QuestionsRepoContract {
  final QuestionsRemoteDataSourceContract _remoteDatasource;

  QuestionsRepoImpl(this._remoteDatasource);

  @override
  Future<BaseResponse<QuestionsDataEntity>> getQuestions(String examId) async {
    final response = await _remoteDatasource.getQuestions(examId: examId);

    return switch (response) {
      SuccessResponse<api.QuestionsResponse>() => _mapSuccessResponse(
        response.data,
      ),
      ErrorResponse<api.QuestionsResponse>() =>
        ErrorResponse<QuestionsDataEntity>(errorMessage: response.errorMessage),
    };
  }

  BaseResponse<QuestionsDataEntity> _mapSuccessResponse(
    api.QuestionsResponse data,
  ) {
    try {
      if (data.questions == null || data.questions!.isEmpty) {
        return ErrorResponse<QuestionsDataEntity>(
          errorMessage: AppStrings.noDataFound,
        );
      }

      final firstQuestion = data.questions!.first;
      final duration = firstQuestion.exam?.duration;
      final title = firstQuestion.exam?.title ?? "Unknown Exam";

      if (duration == null) {
        return ErrorResponse<QuestionsDataEntity>(
          errorMessage: AppStrings.examDurationNotFound,
        );
      }

      final List<QuestionEntity> questionEntities = data.questions!
          .map(_mapApiQuestionToEntity)
          .toList();

      final id = firstQuestion.exam?.id ?? "unknown";

      final entity = QuestionsDataEntity(
        questions: questionEntities,
        durationInMinutes: duration,
        examTitle: title,
        id: id,
      );
      return SuccessResponse<QuestionsDataEntity>(data: entity);
    } catch (e) {
      return ErrorResponse<QuestionsDataEntity>(
        errorMessage: "${AppStrings.errorMapping}: $e",
      );
    }
  }

  QuestionEntity _mapApiQuestionToEntity(api.Question apiQuestion) {
    final type = QuestionTypeEntity.singleChoice;

    return QuestionEntity(
      id: apiQuestion.id ?? '',
      questionText: apiQuestion.question ?? AppStrings.noQuestionText,
      options: apiQuestion.answers?.map((a) => a.answer ?? '').toList() ?? [],
      answerKeys: apiQuestion.answers?.map((a) => a.key ?? '').toList() ?? [],
      correctKey: apiQuestion.correct ?? '',
      type: type,
    );
  }
}
