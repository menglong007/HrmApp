import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';

class EvaluationFormController extends GetxController with StateMixin<EvaluationFormModel> {
  EvaluationFormController({required this.repository});
  final IEvaluationRepositoryForm repository;
  final kpiForm = Rxn<EvaluationFormModel> (null);
  final kpiState = Rx<RxStatus>(RxStatus.loading());


  @override
  void onInit() {
    super.onInit();
    fetchKPIForm();
  }


  Future<void> fetchKPIForm() async {
    change(null, status: RxStatus.loading());
    final result = await repository.fetchKPIForm(Get.parameters['id']!);
    if (result != null) {
      kpiForm.value = result;
      change(result, status: RxStatus.success());
      kpiState.value = RxStatus.success();
    } else {
      change(null, status: RxStatus.error('Error'));
      kpiState.value = RxStatus.error('Error');
    }
  }

  Future<void> onApproved() async {
    final staffId = Get.arguments['staffId'];
    DialogService.loading();
    final result = await repository.onApproved(staffId);
    Get.back();
    if(result == false) {
      final data = await QuickAlert.show(
        context: Get.context!,
        title: "${state?.staff ?? "NAN"} ",
        type: QuickAlertType.success,
        text: "Approved",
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