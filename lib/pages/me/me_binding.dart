import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class MeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MeController>(() => MeController( repository: Get.find() ));
    Get.lazyPut<IEditProfileRepository>(() => EditProfileRepository());
  }
}