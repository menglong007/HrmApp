import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class PayrollDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PayrollDetailController>(() => PayrollDetailController(
      repository: Get.find<IPayrollDetailRepository>()
    ));
    Get.lazyPut<IPayrollDetailRepository>(() => PayrollDetailRepository());
  }
}