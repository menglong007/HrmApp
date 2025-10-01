import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class EvaluateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IEvaluationRepository>(() => EvaluationRepository());
    Get.lazyPut<EvaluationController>(() => EvaluationController());
    Get.lazyPut<SelfEvaluationController>(() => SelfEvaluationController(repository: Get.find()));
    Get.lazyPut<MemberEvaluationController>(() => MemberEvaluationController(repository: Get.find()));
  }
}