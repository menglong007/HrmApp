
class QuestionModel {
  final String id;
  final String question;
  int score;

  QuestionModel({
    required this.id,
    required this.question,
    required this.score,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      question: json['evaluation'],
      score: json['rate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rate': score,
    };
  }
}


class QuestionnaireModel {
  final String? id;
  final String evaluationType;
  final List<QuestionModel> listEvaluateRates;

  QuestionnaireModel({
    required this.evaluationType,
    required this.listEvaluateRates,
    this.id,
  });

  factory QuestionnaireModel.fromJson(Map<String, dynamic> json) {
    return QuestionnaireModel(
      evaluationType: json['evaluationType'],
      listEvaluateRates: List<QuestionModel>.from(json['evaluateRates'].map<QuestionModel>((x) => QuestionModel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'evaluationTypeId': id,
      'evaluateRates': listEvaluateRates.map((e) => e.toJson()).toList(),
    };
  }
}