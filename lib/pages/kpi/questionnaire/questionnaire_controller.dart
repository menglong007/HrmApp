import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';

class QuestionnaireController extends GetxController with StateMixin<QuestionnaireModel> {
  QuestionnaireController({required this.repository});

  final IQuestionnaireRepository repository;
  final evaluationType = RxString('');
  final listQuestionnaire = Rxn<QuestionnaireModel>(null);

  @override
  void onInit() {
    super.onInit();
    fetchQuestionnaire();
  }

  bool? isAllQuestionAnswered() {
      return listQuestionnaire.value?.listEvaluateRates.every((element) => element.score > 0);
  }

  Future<void> fetchQuestionnaire() async {
    change(null, status: RxStatus.loading());
    final result = await repository.fetchQuestionnaire(Get.parameters['id']!, Get.parameters['evaluationTypeId']!);
    if(result == null) {
      change(null, status: RxStatus.error('Error'));
      return;
    }
    if(result.listEvaluateRates.isEmpty){
      change(null, status: RxStatus.empty());
      return;
    }
    listQuestionnaire.value = QuestionnaireModel(id: Get.parameters['evaluationTypeId']! , evaluationType: result.evaluationType, listEvaluateRates: result.listEvaluateRates);
    listQuestionnaire.refresh();
    change(result, status: RxStatus.success());
  }

  Future<void> submitQuestionnaire() async {
    final result = await repository.submitQuestionnaire(Get.parameters['id']!, listQuestionnaire.value!);
    if(result == false) {
      final data = await QuickAlert.show(
        context: Get.context!,
        title: "${listQuestionnaire.value!.evaluationType} ",
        type: QuickAlertType.success,
        text: "Submitted successfully",
        confirmBtnColor: kPrimaryColor,
        barrierDismissible: false,
        onConfirmBtnTap: () {
          Get.back(result: true);
        },
      );
      if(data == true) Get.back(result: true);
      return;
    }
  }
}