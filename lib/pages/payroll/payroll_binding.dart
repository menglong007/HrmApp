import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class PayrollBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PayrollController>(() => PayrollController(repository: Get.find()));
    Get.put<IPayrollRepository>(PayrollRepository());
  }
}