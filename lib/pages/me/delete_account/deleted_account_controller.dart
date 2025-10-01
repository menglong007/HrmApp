import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeletedAccountController extends GetxController {
  DeletedAccountController({ required this.repository });

  @override
  void onInit() {
    textEditingController.addListener(() {
      updateBorderColor(textEditingController.text);
    });
    super.onInit();
  }

  @override
  void onClose() {
    textEditingController.dispose();
    super.onClose();
  }

  final borderColor = Rx<Color>(Colors.grey.shade200);
  final TextEditingController textEditingController = TextEditingController();
  final IDeletedAccountRepository repository;

  void updateBorderColor(String text) {
    if (text == 'CONFIRM') {
      borderColor.value = kSuccessColor;
    } else {
      borderColor.value = Colors.grey.shade200;
    }
  }

  Future<void> onDeletedAccount() async {
    DialogService.loading();
    final result = await repository.onDeletedAccount();
    Get.back();
    if(result != true) {
      await Get.find<StorageService>().setLogout();
      await Get.offAllNamed(PagesRoute.splashScreen);
    }
  }
}