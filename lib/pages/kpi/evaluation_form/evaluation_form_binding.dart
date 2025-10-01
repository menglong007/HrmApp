import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class EvaluationFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EvaluationFormController>(() => EvaluationFormController(repository: Get.find()));
    Get.lazyPut<IEvaluationRepositoryForm>(() => EvaluationFormRepository());
  }

}