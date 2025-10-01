
import 'package:hrm_system/core/repository/base_repository.dart';
import 'package:hrm_system/pages/home/leave_form/leave_form_model.dart';

sealed class ILeaveFormRepository {
  Future<List<LeaveTypeModel>?> getLeaveType();
}

class LeaveFormRepository extends BaseRepository implements ILeaveFormRepository {
  LeaveFormRepository() : super(path: "LeaveType");

  @override
  Future<List<LeaveTypeModel>?> getLeaveType() async {
    final response = await get('/');
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<LeaveTypeModel>((json) => LeaveTypeModel.fromJson(json)).toList();
  }
}