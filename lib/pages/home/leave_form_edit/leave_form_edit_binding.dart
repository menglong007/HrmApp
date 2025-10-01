import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class LeaveFormEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveFormEditController>(
      () => LeaveFormEditController(
        repository: Get.find(),
        repositoryFomDetail: Get.find(),
        repositoryForm: Get.find(),
      ),
    );
    Get.lazyPut<ILeaveFormEditRepository>(() => LeaveFormEditRepository());
    Get.lazyPut<ILeaveFormRepository>(() => LeaveFormRepository());
    Get.lazyPut<ILeaveDetailRepository>(() => LeaveDetailRepository());
  }
}
