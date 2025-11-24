import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';

class HomeStates {
  BaseState<List<SubjectEntity>>? getAllSubjectstats;
  
  HomeStates({this.getAllSubjectstats,});

  HomeStates copyWith({
    BaseState<List<SubjectEntity>>? getAllSubjectstats,
  }) {
    return HomeStates(
      getAllSubjectstats: getAllSubjectstats ?? this.getAllSubjectstats,
    );
  }
}
