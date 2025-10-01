import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class OvertimeDetailController extends GetxController with StateMixin<OvertimeDetailModel?> {
  OvertimeDetailController({required this.repository});
  final TextEditingController noteByManagerController = TextEditingController();
  @override
  void onInit() {
    super.onInit();
    getOvertimeDetail();
  }

  final dataOvertime = Rxn<OvertimeDetailModel>(null);
  final IOvertimeDetailRepository repository;

  Future<void> cancelOverTime() async {
    final result = await repository.cancelOvertime(Get.parameters['id']!);
    if(result != true) {
      getOvertimeDetail();
    }
  }

  Future<void> deletedOverTime() async {
    DialogService.loading();
    final result = await repository.deletedOvertime(Get.parameters['id']!);
    Get.back();
    if(result != true) {
      Get.back(result: true);
    }
  }

  Future<void> acceptOverTime() async {
    DialogService.loading();
    final request = OverTimeApproveRequest(
      noteByManager: noteByManagerController.text,
    );
    final result = await repository.onApproveOverTime(Get.parameters['id']!, request);
    Get.back();
    if(result != true) {
      getOvertimeDetail();
    }
  }

  Future<void> rejectOverTime() async {
    DialogService.loading();
    final request = OverTimeRejectRequest(
      noteByManager: noteByManagerController.text,
    );
    final result = await repository.onRejectOverTime(Get.parameters['id']!, request);
    Get.back();
    if(result != true) {
      getOvertimeDetail();
    }
  }

  Future<void> getOvertimeDetail() async {
    change(null, status: RxStatus.loading());
    final result = await repository.getDetail(Get.parameters['id']!);
    if(result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    noteByManagerController.text = result.noteByManager ?? '';
    change(result, status: RxStatus.success());
  }
}