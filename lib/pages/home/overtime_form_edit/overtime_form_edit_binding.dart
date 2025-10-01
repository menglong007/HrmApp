import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class OvertimeFormEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OvertimeFormEditController>(
      () => OvertimeFormEditController(
        repository: Get.find(),
        repositoryFomDetail: Get.find(),
      ),
    );
    Get.lazyPut<IOverTimeFormEditRepository>(
      () => OvertimeFormEditRepository(),
    );
  }
}
