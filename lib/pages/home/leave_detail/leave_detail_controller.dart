import 'dart:io';
import 'package:hrm_system/share/helper/xcore.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeaveDetailController extends GetxController
    with StateMixin<LeaveDetailModel?> {
  LeaveDetailController({required this.repository});

  final TextEditingController noteByManagerController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getLeaveDetail();
  }

  final ILeaveDetailRepository repository;
  final leaveData = Rxn<LeaveDetailModel>(null);

  Future<void> deletedLeave() async {
    DialogService.loading();
    final result = await repository.onDeleteLeave(Get.parameters['id']!);
    Get.back();
    if (result != true) {
      Get.find<LeaveController>().getLeave();
    }
  }

  Future<void> getLeaveDetail() async {
    change(null, status: RxStatus.loading());
    final result = await repository.getLeave(Get.parameters['id']!);
    if (result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    leaveData.value = result;
    noteByManagerController.text = result.noteByManager ?? '';
    change(result, status: RxStatus.success());
  }

  Future<void> cancelLeave() async {
    DialogService.loading();
    final result = await repository.onCancelLeave(Get.parameters['id']!);
    Get.back();
    if (result != true) {
      getLeaveDetail();
      Get.find<LeaveController>().getLeave();
    }
  }

  Future<void> approveLeave() async {
    DialogService.loading();
    final request = LeaveApproveRequest(
      noteByManager: noteByManagerController.text,
    );
    final result = await repository.onApprovedLeave(
      Get.parameters['id']!,
      request,
    );
    Get.back();
    if (result != true) {
      getLeaveDetail();
      Get.find<LeaveController>().getLeave();
    }
  }

  Future<void> rejectLeave() async {
    DialogService.loading();
    final request = LeaveRejectRequest(
      noteByManager: noteByManagerController.text,
    );
    final result = await repository.onRejectLeave(
      Get.parameters['id']!,
      request,
    );
    Get.back();
    if (result != true) {
      getLeaveDetail();
      Get.find<LeaveController>().getLeave();
    }
  }

  Future<bool> isExistInDownloadPath(String filename) async {
    final storePath = await DirectoryPath().getPath();
    final filePath = '$storePath/$filename';
    return await File(filePath).exists();
  }
}
