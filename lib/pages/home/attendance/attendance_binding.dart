import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class AttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AttendanceController>(() => AttendanceController(repository: Get.find(), repositoryStaff: Get.find()));
    Get.lazyPut<IAttendanceRepository>(() => AttendanceRepository());
    Get.lazyPut<IAttendanceStaffRepository>(() => AttendanceStaffRepository());
  }
}