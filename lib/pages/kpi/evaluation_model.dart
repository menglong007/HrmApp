
class EvaluationModel {
  final String id;
  final String deadline;
  final int score;
  final String status;

  EvaluationModel({
    required this.id,
    required this.deadline,
    required this.score,
    required this.status
  });

  factory EvaluationModel.fromJson(Map<String, dynamic> json) {
    return EvaluationModel(
      id: json['id'],
      deadline: json['date'],
      score: json['score'],
      status: json['status']
    );
  }
}

class MemberEvaluationModel {
  final String id;
  final String fullname;
  final int score;
  final String date;
  final String status;

  MemberEvaluationModel({
    required this.id,
    required this.score,
    required this.date,
    required this.fullname,
    required this.status
  });

  factory MemberEvaluationModel.fromJson(Map<String, dynamic> json) {
    return MemberEvaluationModel(
      id: json['id'],
      date: json['date'],
      score: json['score'],
      fullname: json['fullname'],
      status: json['status'],
    );
  }
}