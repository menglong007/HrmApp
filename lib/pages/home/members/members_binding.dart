import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MembersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MembersController>(
        () => MembersController(repository: Get.find<IMembersRepository>()));
    Get.lazyPut<IMembersRepository>(() => MembersRepository());
  }
}
