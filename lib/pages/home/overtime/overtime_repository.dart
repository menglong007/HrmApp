import 'package:hrm_system/xcore.dart';

sealed class IOverTimeRepository {
  Future<List<OverTimeModel>?> getListOverTimeModel(int year, int month, int index);
}

class OvertimeRepository extends BaseRepository implements IOverTimeRepository {
  OvertimeRepository() : super(path: "MobileOverTime");

  @override
  Future<List<OverTimeModel>?> getListOverTimeModel(int year, int month, int index) async {
    final url = index == 0 ? "/MyOverTimes?year=$year&month=$month" : "/MemberOverTimes?year=$year&month=$month";
    final response = await get(url);
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<OverTimeModel>((json) => OverTimeModel.fromJson(json)).toList();
  }

}