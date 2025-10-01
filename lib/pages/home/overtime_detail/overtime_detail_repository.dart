import 'package:hrm_system/xcore.dart';

sealed class IOvertimeDetailRepository {
  Future<OvertimeDetailModel?> getDetail(String id);
  Future<bool?> cancelOvertime(String id);
  Future<bool?> deletedOvertime(String id);
  Future<bool?> onApproveOverTime(String id, OverTimeApproveRequest request);
  Future<bool?> onRejectOverTime(String id, OverTimeRejectRequest request);
}

class OvertimeDetailRepository extends BaseRepository implements IOvertimeDetailRepository {
  OvertimeDetailRepository() : super(path: "MobileOverTime");

  @override
  Future<OvertimeDetailModel?> getDetail(String id) async {
    final response = await get("/$id");
    final data = await checkError(response);
    if(data == null) return null;
    return OvertimeDetailModel.fromJson(data);
  }

  @override
  Future<bool?> cancelOvertime(String id) async {
    final response = await put('/Cancel/$id', null);
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> deletedOvertime(String id) async {
    final response = await delete('/$id');
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> onApproveOverTime(String id, OverTimeApproveRequest request) async {
    final response = await put("/Approve/$id", request.toJson());
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }

  @override
  Future<bool?> onRejectOverTime(String id, OverTimeRejectRequest request) async {
    final response = await put("/Reject/$id", request.toJson());
    final data = await checkError(response);
    if(data == null) return null;
    return data != null;
  }



}