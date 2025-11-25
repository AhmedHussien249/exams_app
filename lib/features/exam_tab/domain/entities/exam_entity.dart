class ExamEntity {
  final String id;
  final String title;
  final num duration;
  final num numberOfQuestions;

  ExamEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.numberOfQuestions,
  });

  factory ExamEntity.fromJson(Map<String, dynamic> json) {
    return ExamEntity(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as num,
      numberOfQuestions: json['numberOfQuestions'] as num,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'numberOfQuestions': numberOfQuestions,
    };
  }
}
