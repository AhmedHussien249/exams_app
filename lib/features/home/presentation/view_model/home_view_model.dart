import 'dart:async';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/domain/use_case/home_use_case.dart';
import 'package:exams_app/features/home/presentation/view_model/home_events.dart';
import 'package:exams_app/features/home/presentation/view_model/home_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeViewModel extends Cubit<HomeStates> {
  final HomeUseCase _homeUseCase;

  HomeViewModel(this._homeUseCase) : super(HomeStates());

  void doIntent(HomeEvents event) {
    switch (event) {
      case GetAllSubjectsEvent():
        _getAllSubjects(event);
    }
  }

  Future<void> _getAllSubjects(GetAllSubjectsEvent event) async {
    try {
      emit(
        state.copyWith(
          getAllSubjectstats: BaseState<List<SubjectEntity>>(isLoading: true),
        ),
      );
      final response = await _homeUseCase.callAllsubjects();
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
}
