import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
class QuestionnaireBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuestionnaireController>(() => QuestionnaireController(repository: Get.find()));
    Get.lazyPut<IQuestionnaireRepository>(() => QuestionnaireRepository());
  }
}