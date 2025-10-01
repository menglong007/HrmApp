import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class ScheduleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScheduleController>(() => ScheduleController(
      repository: Get.find<IScheduleRepository>()
    ));
    Get.lazyPut<IScheduleRepository>(() => ScheduleRepository());
  }
}