import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class LeaveBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveController>(() => LeaveController(repository: Get.find()));
    Get.lazyPut<ILeaveRepository>(() => LeaveRepository());
  }
}