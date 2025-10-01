import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class DeletedAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DeletedAccountController>(() => DeletedAccountController( repository: Get.find() ));
    Get.lazyPut<IDeletedAccountRepository>(() => DeletedAccountRepository());
  }
}