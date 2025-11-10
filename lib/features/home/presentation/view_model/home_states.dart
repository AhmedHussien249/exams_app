import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';

class HomeStates {
  BaseState<List<SubjectEntity>>? getAllSubjectstats;
  BaseState<SubjectEntity>? getSingelSubjectstats;
  HomeStates({this.getAllSubjectstats, this.getSingelSubjectstats});

  HomeStates copyWith({
    BaseState<List<SubjectEntity>>? getAllSubjectstats,
    BaseState<SubjectEntity>? getSingelSubjectstats,
  }) {
    return HomeStates(
      getAllSubjectstats: getAllSubjectstats ?? this.getAllSubjectstats,
      getSingelSubjectstats:
          getSingelSubjectstats ?? this.getSingelSubjectstats,
    );
  }
}
