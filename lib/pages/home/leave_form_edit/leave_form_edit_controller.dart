import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';


class LeaveFormEditController extends GetxController with StateMixin<LeaveDetailModel?>{
  LeaveFormEditController({required this.repository, required this.repositoryFomDetail, required this.repositoryForm});
  @override
  void onInit() {
    super.onInit();
    getTypes();
    getLeaveDetail();
  }
  final formKey = GlobalKey<FormState>();
  var focusNode = FocusNode();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController fromDateString = TextEditingController();
  final TextEditingController reasonController = TextEditingController(text: '');
  final TextEditingController amountController = TextEditingController(text: '0');

  final TextEditingController toDateController = TextEditingController();
  final TextEditingController toDateString = TextEditingController();

  final typeOfLeaveValue = RxList<LeaveTypeModel>([]);
  final selectTypeOfLeaveValue = Rxn<LeaveTypeModel>(null);
  final listTypeofLeave = RxList<String>();
  final listAttachment = Rx<List<dynamic>>([]);
  final maxAttachment = RxInt(0);

  final ILeaveFormEditRepository repository;
  final ILeaveFormRepository repositoryForm;
  final ILeaveDetailRepository repositoryFomDetail;
  final isTypesEmpty = RxBool(false);

  Future<void> getTypes() async {
    final result = await repositoryForm.getLeaveType();
    if(result == null) {
      return;
    }

    if(result.isEmpty) {
      return;
    }
    typeOfLeaveValue.value = result;
    selectTypeOfLeaveValue.value = typeOfLeaveValue.first;
    isTypesEmpty.value = true;
  }

  Future<void> getLeaveDetail() async {
    change(null, status: RxStatus.loading());
    final result = await repositoryFomDetail.getLeave(Get.parameters['id']!);
    if (result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    fromDateController.text = result.startDate;
    toDateController.text = result.endDate;

    fromDateString.text = result.startDate.toDateTimeFormat();
    toDateString.text = result.endDate.toDateTimeFormat();
    reasonController.text = result.reason;
    amountController.text = result.amount.toString();

    // Ensure the selected type of leave is in the list
    if (typeOfLeaveValue.contains(result.leaveType)) {
      selectTypeOfLeaveValue.value = result.leaveType;
    } else {
      // Handle the case where the leave type is not in the list
      selectTypeOfLeaveValue.value = null;
    }
    listAttachment.value.clear();
    for(final file in result.attached) {
      listAttachment.value.add(file);
    }
    listAttachment.refresh();
    change(result, status: RxStatus.success());
  }

  Future<void> onUpdateLeaveRequest() async {
    final body = UpdateLeaveFormModel(
      startTime: fromDateController.text,
      endTime: toDateController.text,
      amount: num.parse(amountController.text),
      leaveTypeId: selectTypeOfLeaveValue.value!.id,
      reason: reasonController.text,
      oldAttaches: listAttachment.value.whereType<String>().toList(),
      attaches: listAttachment.value.whereType<File>().toList(),
    );
    DialogService.loading();
    final result = await repository.updateLeaveRequest(body, Get.parameters['id']!);
    Get.back();
    if(result != true) {
      Get.back(result: true);
    }
  }

  void onSelectAttachment() async {
    final length = listAttachment.value.length;
    if (length >= 4) {
      toastification.show(
        context: Get.context!,
        type: ToastificationType.error,
        alignment: Alignment.topCenter,
        style: ToastificationStyle.flatColored,
        title: const Text("Error"),
        description: Text("You can only upload 4 attachments"),
        autoCloseDuration: const Duration(seconds: 4),
        showProgressBar: false,
      );
      return;
    }
    await Get.bottomSheet(
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      useRootNavigator: true,
      Wrap(
        children: [
          Container(
            padding: const EdgeInsets.all(kPadding * 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.camera_alt_outlined),
                  title: Text(
                    'gallery'.tr,
                  ),
                  onTap: onSelectGallery,
                ),
                ListTile(
                  leading: Icon(Icons.folder_outlined),
                  title: Text(
                    'attachment'.tr,
                  ),
                  onTap: onSelectFiles,
                ),
                ListTile(
                  leading: Icon(Icons.close_outlined),
                  title: Text(
                    'cancel'.tr,
                  ),
                  onTap: Get.back,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  onSelectGallery() async {
    final results = await ImagePicker().pickMultipleMedia();
    for(final file in results) {
      final length = listAttachment.value.length;
      if (length >= 4) {
        break;
      }
      listAttachment.value.add(File(file.path));
    }
    listAttachment.refresh();
    Get.back();
  }

  onSelectFiles() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: [
        'txt',
        'pdf',
        'jpg',
        'png',
        'doc',
        'docx',
        'ppt',
        'pptx',
        'xls',
        'xlsx'
      ],
    );
    if (result != null) {
      List<File> files = result.paths.map((path) => File(path!)).toList();
      for (var file in files) {
        final length = listAttachment.value.length;
        if (length >= 4) {
          break;
        }
        listAttachment.value.add(file);
      }
      listAttachment.refresh();
    }
    Get.back();
  }
}