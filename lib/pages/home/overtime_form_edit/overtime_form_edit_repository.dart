import 'package:hrm_system/xcore.dart';

sealed class IOverTimeFormEditRepository {
  Future<bool?> changeOverTime(String id, OverTimeFormEditModel body);
}

class OvertimeFormEditRepository extends BaseRepository implements IOverTimeFormEditRepository {
  OvertimeFormEditRepository() : super(path: "MobileOverTime");

  @override
  Future<bool?> changeOverTime(String id, OverTimeFormEditModel body) async {
   final response = await put('/$id', body.toJson());
   final data = await checkError(response);
   if(data == null) return null;
   return data != null;
  }
}