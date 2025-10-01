import 'package:get/get.dart';

import 'xcore.dart';

class BorrowSalaryFormEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BorrowSalaryFormEditController>(
      () => BorrowSalaryFormEditController(
        repository: Get.find<IBorrowSalaryFormEditRepository>(),
      ),
    );
    Get.lazyPut<IBorrowSalaryFormEditRepository>(
      () => BorrowSalaryFormEditRepository(),
    );
  }
}
