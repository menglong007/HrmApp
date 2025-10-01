
import 'package:hrm_system/pages/payroll/payroll_model.dart';
import 'package:hrm_system/pages/payroll/payroll_repository.dart';
import 'package:get/get.dart';

class PayrollController extends GetxController with StateMixin<List<PayrollModel>>{
  PayrollController({required this.repository});
  @override
  void onInit() {
    super.onInit();
    fetchPayroll();
  }
  final listPayroll = Rx<List<PayrollModel>> ([]);
  final IPayrollRepository repository;
  final yearFilter = RxInt(DateTime.now().year);

  void setYearFilter(dynamic year) {
    if(year == yearFilter.value) return;
    yearFilter.value = year;
    yearFilter.refresh();
    update();
  }

  Future<void> fetchPayroll() async  {
    change(null, status: RxStatus.loading());
    final result = await repository.getPayroll(yearFilter.value);
    if(result == null) {
      change(null, status: RxStatus.error('Error'));
      return;
    }

    listPayroll.value = result;
    if(listPayroll.value.isEmpty) {
      change(null, status: RxStatus.empty());
      return;
    }

    change(listPayroll.value, status: RxStatus.success());
    listPayroll.refresh();
  }
}