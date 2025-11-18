import 'package:exams_app/features/subject_tab/domain/result.dart';

Future<Result<T>> executeApi<T>(Future<T> Function() apiCall) async {
  try {
    var result = await apiCall();
    return Success(result);
  } on Exception catch(ex) {
    return Failure(ex);
  }
}