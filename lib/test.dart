import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/api/api_client/api_client.dart';
import 'package:exams_app/features/home/api/data_sources/home_remot_datasource_impe.dart';
import 'package:exams_app/features/home/data/repo/home_repo_imple.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/domain/use_case/home_use_case.dart';

Future<void> main() async {
  // إعداد الـ Dio والـ Layers
  final dio = Dio(BaseOptions(baseUrl: "https://exam.elevateegy.com/api/v1"));

  // Interceptor لعرض كل request/response
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        print("➡️ REQUEST: ${options.method} ${options.uri}");
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print("⬅️ RESPONSE[${response.statusCode}]");
        return handler.next(response);
      },
      onError: (DioError e, handler) {
        print(
          "❌ ERROR[${e.response?.statusCode}] URL: ${e.requestOptions.uri}",
        );
        return handler.next(e);
      },
    ),
  );

  final apiClient = ApiClient(dio);
  final remote = HomeRemotDatasourceImpe(apiClient);
  final repo = HomeRepoImple(remote);
  final useCase = HomeUseCase(repo);

  const token =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5MGVjOTc3OGZiMTlhZDk1NWIyNWYwYiIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzYyNTc2ODgyfQ.wAPodi0FIY4RgVXI4KTIlnspqraAXhY5U-1BwT2tA94";

  print("🟦 Fetching all subjects...");
  final BaseResponse<List<SubjectEntity>> allResponse = await useCase
      .callAllsubjects(token);

  String? firstId;
  switch (allResponse) {
    case SuccessResponse<List<SubjectEntity>>():
      print("✅ All subjects loaded successfully:");
      for (var s in allResponse.data) {
        print("- ${s.icone}: ${s.name}");
      }
      if (allResponse.data.isNotEmpty) {
        firstId = allResponse.data.first.id; // ناخد أول ID موجود
      }
      break;

    case ErrorResponse<List<SubjectEntity>>():
      print("❌ Error loading all subjects: ${allResponse.errorMessage}");
      return;
  }

  if (firstId == null) {
    print("❌ No subjects found, cannot test single subject.");
    return;
  }

  print("\n🟩 Fetching single subject with ID: $firstId...");
  final BaseResponse<SubjectEntity> singleResponse = await useCase
      .callSinglesubject(firstId, token);

  switch (singleResponse) {
    case SuccessResponse<SubjectEntity>():
      print("✅ Single subject loaded successfully:");
      print("ID: ${singleResponse.data.id}");
      print("Name: ${singleResponse.data.name}");
      print("Icon: ${singleResponse.data.icone}");
      break;

    case ErrorResponse<SubjectEntity>():
      print("❌ Error loading single subject: ${singleResponse.errorMessage}");
      break;
  }

  print("\n🎯 Test finished.");
}
