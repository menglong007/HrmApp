import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
class OvertimeFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OvertimeFormController>(() => OvertimeFormController( repository: Get.find() ));
    Get.lazyPut<IOvertimeFormRepository>(() => OvertimeFormRepository());
  }
}