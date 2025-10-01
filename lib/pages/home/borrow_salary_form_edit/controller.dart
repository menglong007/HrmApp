import 'package:hrm_system/share/widget/dialog_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../borrow_salary/model.dart';
import 'xcore.dart';

class BorrowSalaryFormEditController extends GetxController {
  BorrowSalaryFormEditController({required this.repository});

  final IBorrowSalaryFormEditRepository repository;
  final String id = Get.parameters['id']!;

  TextEditingController reasonCtl = TextEditingController();
  TextEditingController amountCtl = TextEditingController();
  late final num status;
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    final data = Get.arguments as BorrowSalaryModel;
    reasonCtl.text = data.reason;
    amountCtl.text = data.amount.toString();
    status = data.status;
  }

  onRemove() async {
    DialogService.loading();
    final result = await repository.remove(id);
    Get.back();
    if (result != null) {
      Get.back(result: true);
    }
  }

  onRequestBorrowSalary() async {
    final body = BorrowSalaryFormEditModel(
      reason: reasonCtl.text,
      amount: num.parse(amountCtl.text),
    );
    DialogService.loading();
    final result = await repository.update(id, body);
    Get.back();
    if (result != true) {
      Get.back(result: true);
    }
  }

  hideButton() {
    if (status == 1) return true;
    if (status == 4) return true;
    return false;
  }
}
