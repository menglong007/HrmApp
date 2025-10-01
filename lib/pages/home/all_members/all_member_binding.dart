import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class AllMembersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllMembersController>(() => AllMembersController(
      repository: Get.find<IAllMemberRepository>()
    ));
    Get.lazyPut<IAllMemberRepository>(() => AllMemberRepository());
  }
}