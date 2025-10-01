import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
class LeaveDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeaveDetailController>(() => LeaveDetailController(repository: Get.find()));
    Get.lazyPut<ILeaveDetailRepository>(() => LeaveDetailRepository());
  }
}
