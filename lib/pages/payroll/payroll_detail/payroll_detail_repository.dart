import 'package:hrm_system/xcore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

sealed class IPayrollDetailRepository {
  Future<PayrollDetailModel?> getPayrollDetail(String id);
  Future<Uint8List?> downloadFile(String id);
}

class PayrollDetailRepository extends BaseRepository implements IPayrollDetailRepository {
  PayrollDetailRepository() : super(path: "MobileSalary");

  @override
  Future<PayrollDetailModel?> getPayrollDetail(String id) async {
    final response = await get('/$id');
    final data = await checkError(response);
    if(data == null) return null;
    return PayrollDetailModel.fromJson(data);
  }

  @override
  Future<Uint8List?> downloadFile(String id) async {
    // BUG: Base Repository
    final response = await Dio().get(
      '${RemoteConfigService.baseUrl}/MobileSalary/Export/$id',
      options: Options(
        headers: {
          'Authorization': 'Bearer ${storage.token}'
        },
        responseType: ResponseType.bytes,
      ),
    );
    return response.data;
  }
}