import 'dart:io';

import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/home/data/models/singel_subject_response/singel_subject_response.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio) = _ApiClient;
  @GET(ApiConstants.subjects)
  Future<SubjectResponse> getAllSubjects(@Header("token") String token);
  //
  @GET(ApiConstants.subjectById)
  Future<SingelSubjectResponse> getSingleSubject(
    @Path("id") String subjectId,
    @Header("token") String token,
  );
  //
  @DELETE(ApiConstants.subjectById)
  Future<void> deleteSubject(
    @Path("id") String subjectId,
    @Header("token") String token,
  );
  //
  @POST(ApiConstants.subjects)
  @MultiPart()
  Future<void> addSubject(
    @Header('token') String token,
    @Part(name: "name") String name,
    @Part(name: "icon") File icon,
  );
  //
  @PUT(ApiConstants.subjectById)
  @MultiPart()
  Future<void> updateSubjects(
    @Header('token') String token,
    @Path("id") String subjectId,
    @Part(name: "name") String name,
    @Part(name: "icon") File? icon,
  );
}
