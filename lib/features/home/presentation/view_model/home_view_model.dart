import 'dart:async';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/domain/use_case/home_use_case.dart';
import 'package:exams_app/features/home/presentation/view_model/home_events.dart';
import 'package:exams_app/features/home/presentation/view_model/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeViewModel extends Cubit<HomeStates> {
  final HomeUseCase _homeUseCase;
  final AppPreferences _appPreferences;

  HomeViewModel(this._homeUseCase, this._appPreferences) : super(HomeStates());

  void doIntent(HomeEvents event) {
    switch (event) {
      case GetAllSubjectsEvent():
        _getAllSubjects(event);
      case GetSingelSubjectEvent():
        _getSingelSubject(event);
    }
  }

  Future<void> _getAllSubjects(GetAllSubjectsEvent event) async {
    final token = _appPreferences.getToken() ??
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5MTE1MDIwOGZiMTlhZDk1NWIyNjMyNCIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzYyNzQzNTYzfQ.L16nfzFB_zw__lIWHk2A4r5w15KOrHMixK85xUnXnkE';

    try {
      emit(
        state.copyWith(
          getAllSubjectstats: BaseState<List<SubjectEntity>>(isLoading: true),
        ),
      );
      final response = await _homeUseCase.callAllsubjects(token);
      switch (response) {
        case SuccessResponse<List<SubjectEntity>>():
          emit(
            state.copyWith(
              getAllSubjectstats: BaseState<List<SubjectEntity>>(
                data: response.data,
                isLoading: false,
              ),
            ),
          );
        case ErrorResponse<List<SubjectEntity>>():
          emit(
            state.copyWith(
              getAllSubjectstats: BaseState<List<SubjectEntity>>(
                errorMessage: response.errorMessage,
                isLoading: false,
              ),
            ),
          );
      }
    } catch (e) {
      emit(
        state.copyWith(
          getAllSubjectstats: BaseState<List<SubjectEntity>>(
            errorMessage: e.toString(),
            isLoading: false,
          ),
        ),
      );
    }
  }

  Future<void> _getSingelSubject(GetSingelSubjectEvent event) async {
    final token = _appPreferences.getToken() ??
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5MTE1MDIwOGZiMTlhZDk1NWIyNjMyNCIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzYyNzQzNTYzfQ.L16nfzFB_zw__lIWHk2A4r5w15KOrHMixK85xUnXnkE';
    final id = "67003a9a728c92b7fdf4350a";

    try {
      emit(
        state.copyWith(
          getSingelSubjectstats: BaseState<SubjectEntity>(isLoading: true),
        ),
      );
      final response = await _homeUseCase.callSinglesubject(id, token);
      switch (response) {
        case SuccessResponse<SubjectEntity>():
          emit(
            state.copyWith(
              getSingelSubjectstats: BaseState<SubjectEntity>(
                data: response.data,
                isLoading: false,
              ),
            ),
          );
        case ErrorResponse<SubjectEntity>():
          emit(
            state.copyWith(
              getSingelSubjectstats: BaseState<SubjectEntity>(
                errorMessage: response.errorMessage,
                isLoading: false,
              ),
            ),
          );
      }
    } catch (e) {
      emit(
        state.copyWith(
          getSingelSubjectstats: BaseState<SubjectEntity>(
            errorMessage: e.toString(),
            isLoading: false,
          ),
        ),
      );
    }
  }
}
