class EvaluationTypeModel {
  final String id;
  final String name;
  final num score;

  EvaluationTypeModel({
    required this.id,
    required this.name,
    required this.score,
  });

  factory EvaluationTypeModel.fromJson(Map<String, dynamic> json) {
    return EvaluationTypeModel(
      id: json['id'],
      name: json['name'],
      score: json['score'],
    );
  }
}



class EvaluationFormModel {
  final String date;
  final String staff;
  final num score;
  final String position;
  final String status;
  final List<EvaluationTypeModel> evaluationType;

  EvaluationFormModel({
    required this.date,
    required this.staff,
    required this.score,
    required this.position,
    required this.status,
    required this.evaluationType,
  });


  factory EvaluationFormModel.fromJson(Map<String, dynamic> json) {
    return EvaluationFormModel(
      date: json['date'],
      staff: json['staff'],
      score: json['score'],
      status: json['status'],
      position: json['position'],
      evaluationType: json['evaluationTypes'] != null ? (json['evaluationTypes'].map<EvaluationTypeModel>((i) => EvaluationTypeModel.fromJson(i)).toList()) : [],
    );
  }
}