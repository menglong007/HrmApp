import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(repository: Get.find(), repositoryAttendance: Get.find()));
    Get.lazyPut<IAttendanceRepository>(() => AttendanceRepository());
    Get.lazyPut<IHomeRepository>(() => HomeRepository());
  }
}
