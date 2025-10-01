import 'package:get/get.dart';
import 'package:hrm_system/pages/company_request/company_request_repository.dart';

import '../../core/service/storage_service.dart';
import 'company_request_controller.dart';

class CompanyRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(() => StorageService());
    Get.lazyPut(() => CompanyRequestController(repository: Get.find()));
    Get.lazyPut<ISignUpRepository>(() => SignUpRepository());
  }

}