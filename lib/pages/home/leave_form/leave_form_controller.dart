import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';

class LeaveFormController extends GetxController
    with StateMixin<List<LeaveTypeModel>> {
  LeaveFormController({required this.repository, required this.repositoryMain});

  @override
  void onInit() {
    super.onInit();
    getTypes();
  }

  final formKey = GlobalKey<FormState>();
  var focusNode = FocusNode();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController fromDateString = TextEditingController();
  final TextEditingController reasonController =
      TextEditingController(text: '');
  final TextEditingController amountController =
      TextEditingController(text: '1');

  final TextEditingController toDateController = TextEditingController();
  final TextEditingController toDateString = TextEditingController();

  final typeOfLeaveValue = Rxn<LeaveTypeModel>(null);
  final listTypeofLeave = RxList<String>();
  final listAttachment = Rx<List<File>>([]);
  final maxAttachment = RxInt(0);

  final ILeaveFormRepository repository;
  final ILeaveRepository repositoryMain;
  final isTypesEmpty = RxBool(false);

  Future<void> getTypes() async {
    change(null, status: RxStatus.loading());
    final result = await repository.getLeaveType();
    if (result == null) {
      change(null, status: RxStatus.error());
      return;
    }

    if (result.isEmpty) {
      change(result, status: RxStatus.empty());
      return;
    }

    change(result, status: RxStatus.success());
    typeOfLeaveValue.value = result.first;
    isTypesEmpty.value = true;
  }

  void requestLeave() async {
    final body = LeaveFormModel(
      amount: num.parse(amountController.text),
      startTime: fromDateController.text,
      leaveTypeId: typeOfLeaveValue.value!.id,
      endTime: toDateController.text,
      attaches: listAttachment.value,
      reason: reasonController.text,
    );
    DialogService.loading();
    final result = await repositoryMain.addLeaveRequest(body);
    Get.back();
    if (result != true) {
      Get.find<LeaveController>().getLeave();
      Get.back();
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
    FilePickerResult? result = await FilePicker.platform.pickFiles(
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
