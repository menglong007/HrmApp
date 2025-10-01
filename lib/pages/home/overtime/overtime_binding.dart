
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class OvertimeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OvertimeController>(() => OvertimeController( repository: Get.find() ));
    Get.lazyPut<IOverTimeRepository>(() => OvertimeRepository());
  }

}