
import 'package:hrm_system/core/repository/base_repository.dart';
import 'package:hrm_system/pages/xcore.dart';

sealed class IMyScheduleRepository {
  Future<List<MyScheduleModel>?> getMySchedule();
}

class MyScheduleRepository extends BaseRepository implements IMyScheduleRepository {
  MyScheduleRepository() : super(path: "MobileSchedule");

  @override
  Future<List<MyScheduleModel>?> getMySchedule() async {
    final response = await get('');
    final data = await checkError(response);
    if (data == null) return null;
    return data.map<MyScheduleModel>((e) => MyScheduleModel.fromJson(e)).toList();
  }
}