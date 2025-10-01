import 'package:hrm_system/xcore.dart';

sealed class ILeaveFormEditRepository {
  Future<bool?> updateLeaveRequest(UpdateLeaveFormModel body, String id);
}

class LeaveFormEditRepository extends BaseRepository implements ILeaveFormEditRepository {
  LeaveFormEditRepository() : super(path: "MobileLeave");

  @override
  Future<bool?> updateLeaveRequest(UpdateLeaveFormModel body, String id) async {
    final response = await put('/$id', await body.toFromData());
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }
}