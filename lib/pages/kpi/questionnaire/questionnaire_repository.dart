import 'package:hrm_system/xcore.dart';

sealed class IQuestionnaireRepository {
  Future<QuestionnaireModel?> fetchQuestionnaire(String id, String evaluationTypeId);
  Future<bool?> submitQuestionnaire(String id, QuestionnaireModel body);
}

class QuestionnaireRepository extends BaseRepository implements IQuestionnaireRepository {
  QuestionnaireRepository() : super(path: 'MobileEvaluate');

  @override
  Future<QuestionnaireModel?> fetchQuestionnaire(String id, String evaluationTypeId) async {
    final response = await get('/$id/EvaluationRate/$evaluationTypeId');
    final data = await checkError(response);
    if(data == null) return null;
    return QuestionnaireModel.fromJson(data);
  }

  @override
  Future<bool?> submitQuestionnaire(String id, QuestionnaireModel body) async {
    final response = await put('/$id', body.toJson());
    final data = await checkError(response);
    return data != null;
  }
}