import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/results/data/data_source/results_local_data_source_contract.dart';
import 'package:exams_app/features/results/data/mappers/exam_result_mapper.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart'; // تأكد من استيراد الموديل
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';
import 'package:exams_app/features/results/domain/repos/results_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsRepoContract)
class ResultsRepoImpl implements ResultsRepoContract {
  final ResultsLocalDataSourceContract _localDataSource;

  ResultsRepoImpl(this._localDataSource);

  @override
  Future<BaseResponse<List<ExamResultEntity>>> getHistoryResults() async {
    try {
      final response = await _localDataSource.getHistoryResults();

      if (response is SuccessResponse) {
        final models =
            (response as SuccessResponse).data as List<CachedExamResult>;

        final entities = models.map((model) => model.toEntity()).toList();

        return SuccessResponse(data: entities);
      } else {
        final error = response as ErrorResponse;
        return ErrorResponse(errorMessage: error.errorMessage);
      }
    } catch (e) {
      return ErrorResponse(
        errorMessage: "${AppStrings.failedToLoadResults} $e",
      );
    }
  }
}
