import 'package:hrm_system/xcore.dart';

sealed class IOvertimeFormRepository {
  Future<bool?> requestOverTime(OvertimeFormModel body);
}

class OvertimeFormRepository extends BaseRepository implements IOvertimeFormRepository {
  OvertimeFormRepository() : super(path: "MobileOverTime");

  @override
  Future<bool?> requestOverTime(OvertimeFormModel body) async {
   final response = await post('', body.toJson());
   final data = await checkError(response);
   if(data == null) return null;
   return data != null;
  }
}