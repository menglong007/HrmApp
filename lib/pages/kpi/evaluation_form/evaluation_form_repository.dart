import 'package:hrm_system/xcore.dart';

sealed class IEvaluationRepositoryForm {
  Future<EvaluationFormModel?> fetchKPIForm(String id);
  Future<bool?> onApproved(String id);
}

class EvaluationFormRepository extends BaseRepository implements IEvaluationRepositoryForm {
  EvaluationFormRepository() : super(path: 'MobileEvaluate');

  @override
  Future<EvaluationFormModel?> fetchKPIForm(String id) async {
    final response = await get('/$id');
    final data = await checkError(response);
    if (data != null) {
      return EvaluationFormModel.fromJson(data);
    }
    return null;
  }

  @override
  Future<bool?> onApproved(String id) async {
    final response = await put('/Approve/$id', null);
    final data = await checkError(response);
    return data != null;
  }
}