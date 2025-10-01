
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class OvertimeDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OvertimeDetailController>(() => OvertimeDetailController( repository: Get.find() ));
    Get.lazyPut<IOvertimeDetailRepository>(() => OvertimeDetailRepository());
  }
}