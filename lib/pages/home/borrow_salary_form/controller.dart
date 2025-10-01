import 'package:hrm_system/xcore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class BorrowSalaryFormController extends GetxController {
  BorrowSalaryFormController({required this.repository});

  final IBorrowSalaryFormRepository repository;
  TextEditingController reasonCtl = TextEditingController();
  TextEditingController amountCtl = TextEditingController();

  final formKey = GlobalKey<FormState>();

  onRequestBorrowSalary() async {
    final body = BorrowSalaryFormModel(
      reason: reasonCtl.text,
      amount: num.parse(amountCtl.text),
    );
    DialogService.loading();
    final result = await repository.addBorrowSalary(body);
    Get.back();
    if (result != true) {
      Get.back(result: true);
    }
  }
}
