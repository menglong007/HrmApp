import 'package:hrm_system/xcore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OvertimeFormEditController extends GetxController with StateMixin<bool> {
  OvertimeFormEditController({
    required this.repository,
    required this.repositoryFomDetail,
  });

  TextEditingController dateCtl = TextEditingController();
  TextEditingController dateString = TextEditingController();
  TextEditingController fromTime = TextEditingController();
  TextEditingController toTime = TextEditingController();
  TextEditingController reasonCtl = TextEditingController();
  TextEditingController amountTime = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final IOverTimeFormEditRepository repository;
  final IOvertimeDetailRepository repositoryFomDetail;
  final id = Get.parameters['id']!;

  @override
  void onInit() {
    super.onInit();
    getDetail();
  }

  Future<void> getDetail() async {
    change(false, status: RxStatus.loading());
    final result = await repositoryFomDetail.getDetail(id);
    if (result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    dateCtl.text = result.date.toDateFormat();
    dateString.text = result.date;

    var times = result.times.split(" - ");
    fromTime.text = times[0];
    toTime.text = times[1];
    reasonCtl.text = result.reason;
    amountTime.text = result.amountInHours.toString();
    change(true, status: RxStatus.success());
  }

  void onChangeOverTime() async {
    final body = OverTimeFormEditModel(
        date: dateString.text.toRequestDateFormat(),
        time: "${fromTime.text} - ${toTime.text}",
        reason: reasonCtl.text,
        amountInHours: num.parse(amountTime.text));
    DialogService.loading();
    final result = await repository.changeOverTime(id, body);
    Get.back();
    if (result != true) {
      Get.back(result: true);
    }
  }
}
