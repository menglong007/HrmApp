import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class LeaveFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveFormController>(() => LeaveFormController(repository: Get.find(), repositoryMain: Get.find()));
    Get.lazyPut<ILeaveFormRepository>(() => LeaveFormRepository());
    Get.lazyPut<ILeaveRepository>(() => LeaveRepository());
  }
}