
import 'package:hrm_system/core/repository/xcore.dart';
import 'package:hrm_system/pages/kpi/evaluation_model.dart';

sealed class IEvaluationRepository {
  Future<List<EvaluationModel>?> fetchKPI(int year);
  Future<List<MemberEvaluationModel>?> fetchMemberKPI(int month, int year);
}

class EvaluationRepository extends BaseRepository implements IEvaluationRepository {
  EvaluationRepository() : super(path: 'MobileEvaluate');

  @override
  Future<List<EvaluationModel>?> fetchKPI(int year) async {
    final response = await get('?year=$year');
    final data = await checkError(response);
    if(data == null) return null;
    final listData = <EvaluationModel> [];
    data.forEach((k) => listData.add(EvaluationModel.fromJson(k)));
    return listData;
  }

  @override
  Future<List<MemberEvaluationModel>?> fetchMemberKPI(int month, int year) async {
    final response = await get('/MemberEvaluates?year=$year&month=$month');
    final data = await checkError(response);
    if(data == null) return null;
    final listData = <MemberEvaluationModel> [];
    data.forEach((k) => listData.add(MemberEvaluationModel.fromJson(k)));
    return listData;
  }
}