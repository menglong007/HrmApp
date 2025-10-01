import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditProfileController>(() => EditProfileController( repository: Get.find() ));
    Get.lazyPut<IEditProfileRepository>(() => EditProfileRepository());
  }
}