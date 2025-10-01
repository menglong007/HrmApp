import 'package:get/get.dart';
import 'package:hrm_system/pages/pages_controller.dart';
import 'package:hrm_system/pages/pages_repository.dart';

import '../core/repository/base_repository.dart';
import '../core/service/storage_service.dart';

class PagesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StorageService>(() => StorageService());
    Get.lazyPut<PagesController>(() => PagesController(repository: Get.find()));
    Get.lazyPut<IPagesRepository>(() => PagesRepository());
    Get.put<TokenRepository>(TokenRepository());
  }
}