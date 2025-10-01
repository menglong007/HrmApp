import "package:hrm_system/xcore.dart";

sealed class ILeaveRepository {
  Future<List<LeaveModel>?> getLeave(int year, int month, int index);
  Future<bool?> addLeaveRequest(LeaveFormModel body);
}

class LeaveRepository extends BaseRepository implements ILeaveRepository {
  LeaveRepository() : super(path: "MobileLeave");

  @override
  Future<List<LeaveModel>?> getLeave(int year, int month, int index) async {
    final url = index == 0 ? "/MyLeaves?year=$year&month=$month" : "/MemberLeaves?year=$year&month=$month";
    final response = await get(url);
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<LeaveModel>((e) => LeaveModel.fromJson(e)).toList();
  }


  @override
  Future<bool?> addLeaveRequest(LeaveFormModel body) async {
    final response = await post('', await body.toFromData());
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }
}