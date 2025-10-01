import 'package:hrm_system/xcore.dart';

sealed class ILeaveDetailRepository {
  Future<LeaveDetailModel?> getLeave(String id);

  Future<bool?> onCancelLeave(String id);

  Future<bool?> onApprovedLeave(String id, LeaveApproveRequest request);

  Future<bool?> onRejectLeave(String id, LeaveRejectRequest request);

  Future<bool?> onDeleteLeave(String id);
}

class LeaveDetailRepository extends BaseRepository
    implements ILeaveDetailRepository {
  LeaveDetailRepository() : super(path: "MobileLeave");

  @override
  Future<LeaveDetailModel?> getLeave(String id) async {
    final response = await get('/$id');
    final data = await checkError(response);
    if (data == null) return null;
    return LeaveDetailModel.fromJson(data);
  }

  @override
  Future<bool?> onCancelLeave(String id) async {
    final response = await put("/Cancel/$id", null);
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> onDeleteLeave(String id) async {
    final response = await delete("/$id");
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> onApprovedLeave(String id, LeaveApproveRequest request) async {
    final response = await put("/Approve/$id", request.toJson());
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> onRejectLeave(String id, LeaveRejectRequest request) async {
    final response = await put("/Reject/$id", request.toJson());
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }
}
