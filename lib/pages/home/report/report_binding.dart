import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class ReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReportController>(() => ReportController(repository: Get.find(), repositoryStaff: Get.find()));
    Get.lazyPut<IReportRepository>(() => ReportRepository());
    Get.lazyPut<IReportStaffRepository>(() => ReportStaffRepository());
  }
}