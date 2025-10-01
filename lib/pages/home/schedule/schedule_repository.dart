
import 'package:hrm_system/core/repository/base_repository.dart';
import 'package:hrm_system/pages/home/schedule/xcore.dart';

sealed class IScheduleRepository {
  Future<List<ScheduleModel>?> getSchedule(String id);
}

class ScheduleRepository extends BaseRepository implements IScheduleRepository {
  ScheduleRepository() : super(path: "MobileSchedule");

  @override
  Future<List<ScheduleModel>?> getSchedule(String id) async {
    final response = await get('/$id');
    final data = await checkError(response);
    if (data == null) return null;
    return data.map<ScheduleModel>((e) => ScheduleModel.fromJson(e)).toList();
  }
}