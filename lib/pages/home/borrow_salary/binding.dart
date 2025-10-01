import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class BorrowSalaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BorrowSalaryController>(() => BorrowSalaryController(
        repository: Get.find<IBorrowSalaryRepository>()));
    Get.lazyPut<IBorrowSalaryRepository>(() => BorrowSalaryRepository());
  }
}
