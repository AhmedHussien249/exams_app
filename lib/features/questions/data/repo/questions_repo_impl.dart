import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_errors_constants';
import 'package:exams_app/core/storage/app_preferences.dart';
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
  final AppPreferences _appPreferences;

  QuestionsRepoImpl(this._remoteDatasource, this._appPreferences);

  @override
  Future<BaseResponse<QuestionsDataEntity>> getQuestions(String examId) async {
    final token = _appPreferences.getToken();
    if (token == null || token.isEmpty) {
      return ErrorResponse<QuestionsDataEntity>(
        errorMessage: ApiErrorsConstants.unauthorizedError,
      );
    }

    final response = await _remoteDatasource.getQuestions(
      examId: examId,
      token: token,
    );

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
          errorMessage: "no data found",
        );
      }

      final duration = data.questions!.first.exam?.duration;
      if (duration == null) {
        return ErrorResponse<QuestionsDataEntity>(
          errorMessage: "Exam duration not found.",
        );
      }

      final List<QuestionEntity> questionEntities = data.questions!
          .map(_mapApiQuestionToEntity)
          .toList();

      final entity = QuestionsDataEntity(
        questions: questionEntities,
        durationInMinutes: duration,
      );
      return SuccessResponse<QuestionsDataEntity>(data: entity);
    } catch (e) {
      return ErrorResponse<QuestionsDataEntity>(
        errorMessage: e.toString(), //"${ApiErrorsConstants.mappingError}: ,
      );
    }
  }

  QuestionEntity _mapApiQuestionToEntity(api.Question apiQuestion) {
    final type = (apiQuestion.type == api.Type.SINGLE_CHOICE)
        ? QuestionTypeEntity.singleChoice
        : QuestionTypeEntity.multiChoice;

    return QuestionEntity(
      id: apiQuestion.id ?? '',
      questionText: apiQuestion.question ?? 'No question text',
      options: apiQuestion.answers?.map((a) => a.answer ?? '').toList() ?? [],
      answerKeys:
          apiQuestion.answers?.map((a) => a.key?.name ?? '').toList() ?? [],
      correctKey: apiQuestion.correct?.name ?? '',
      type: type,
    );
  }
}
