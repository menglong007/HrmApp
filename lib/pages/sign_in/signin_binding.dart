import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignInController(repository: Get.find()));
    Get.lazyPut<ISignInRepository>(() => SignInRepository());
    Get.lazyPut<NotificationService>(() => NotificationService());
    Get.lazyPut<RemoteConfigService>(() => RemoteConfigService());
    Get.put(() => StorageService());
  }
}