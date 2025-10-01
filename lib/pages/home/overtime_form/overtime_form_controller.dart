import 'package:hrm_system/xcore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OvertimeFormController extends GetxController {
  OvertimeFormController({required this.repository});
  TextEditingController dateCtl = TextEditingController();
  TextEditingController dateString = TextEditingController();
  TextEditingController fromTime = TextEditingController();
  TextEditingController toTime =  TextEditingController();
  TextEditingController reasonCtl = TextEditingController();
  TextEditingController amountTime = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final IOvertimeFormRepository repository;


  void onRequestOverTime() async {
    final body = OvertimeFormModel(
        date: dateString.text,
        time: "${fromTime.text} - ${toTime.text}" ,
        reason: reasonCtl.text,
        amountInHours: num.parse(amountTime.text)
    );
    DialogService.loading();
    final result = await repository.requestOverTime(body);
    Get.back();
    if(result != true) {
      Get.find<OvertimeController>().getOverTimeList();
      Get.back();
    }
  }
}