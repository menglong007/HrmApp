import 'package:hrm_system/xcore.dart';

sealed class IPayrollRepository {
  Future<List<PayrollModel>?> getPayroll(int year);
}

class PayrollRepository extends BaseRepository implements IPayrollRepository {
  PayrollRepository() : super(path: "MobileSalary");

  @override
  Future<List<PayrollModel>?> getPayroll(int year) async {
    final response = await get('?year=$year');
    final data = await checkError(response);
    if(data == null) return null;
    final listData = <PayrollModel> [];
    data.forEach((k) => listData.add(PayrollModel.fromJson(k)));
    return listData;
  }
}