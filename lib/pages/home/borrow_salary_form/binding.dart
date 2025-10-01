import 'package:get/get.dart';

import 'xcore.dart';

class BorrowSalaryFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BorrowSalaryFormController>(
      () => BorrowSalaryFormController(
        repository: Get.find<IBorrowSalaryFormRepository>(),
      ),
    );
    Get.lazyPut<IBorrowSalaryFormRepository>(
      () => BorrowSalaryFormRepository(),
    );
  }
}
