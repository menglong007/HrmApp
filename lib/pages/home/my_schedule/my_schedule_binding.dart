import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MyScheduleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyScheduleController>(() => MyScheduleController(
      repository: Get.find<IMyScheduleRepository>()
    ));
    Get.lazyPut<IMyScheduleRepository>(() => MyScheduleRepository());
  }
}