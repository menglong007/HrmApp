import 'dart:io';
import 'package:hrm_system/share/helper/xcore.dart';
import 'package:dio/dio.dart';
import 'package:file_icon/file_icon.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:open_filex/open_filex.dart';

class LeaveDetailView extends GetView<LeaveDetailController> {
  const LeaveDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: kPrimaryColor.withValues(alpha: 0.8),
        title: Text('leave_detail'.tr),
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        centerTitle: true,
        actions: [
          Visibility(
            visible: Get.arguments != true,
            child: IconButton(
              onPressed: () async {
                final result = await Get.toNamed(
                    HomeRoute.leaveFormEdit(Get.parameters['id']!));
                if (result != null) {
                  controller.getLeaveDetail();
                }
              },
              icon: const Icon(
                Icons.edit_note_sharp,
                size: kIconSize * 1.2,
              ),
            ),
          )
        ],
      ),
      body: controller.obx(
        (state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                right: kPadding,
                left: kPadding,
                top: kPadding,
                bottom: Get.height / 8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LeaveTileWidget(
                      label: 'from_date'.tr,
                      value: state!.startDate.toDateTimeFormat()),
                  const Gap(kSpace),
                  LeaveTileWidget(
                      label: 'to_date'.tr,
                      value: state.endDate.toDateTimeFormat()),
                  const Gap(kSpace),
                  LeaveTileWidget(
                      label: 'amount'.tr, value: state.amount.toString()),
                  const Gap(kSpace),
                  LeaveTileWidget(
                      label: 'type_leave'.tr, value: state.leaveType.name),
                  const Gap(kSpace),
                  LeaveTileWidget(label: 'reason'.tr, value: state.reason),
                  const Gap(kSpace),
                  LeaveTileStatusWidget(
                      label: 'status'.tr, status: state.status),
                  const Gap(kSpace),
                  if (state.attached.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(kPadding * 2),
                      child: Text(
                        "attachment".tr,
                        style: const TextStyle(color: kLabelTextFieldColor),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  Wrap(
                    children: List.generate(state.attached.length, (index) {
                      final file = state.attached[index];
                      return FutureBuilder<bool>(
                        future: controller.isExistInDownloadPath(file),
                        builder: (context, snapshot) {
                          final exists = snapshot.data ?? false;
                          return ObxValue((progress) {
                            return ListTile(
                              title: Text(file),
                              onLongPress: () async {
                                final storePath =
                                    await DirectoryPath().getPath();
                                final filePath = '$storePath/$file';
                                final tempFile = File(filePath);
                                tempFile.delete();
                                controller.update();
                              },
                              visualDensity: const VisualDensity(vertical: 3),
                              trailing:
                                  _dynamicIcon(file, progress.value, exists),
                              leading: file.split('/').last.isImage()
                                  ? Image.network(
                                      "${RemoteConfigService.baseUrlBucket}/$file",
                                      width: 50,
                                      height: 50,
                                    )
                                  : FileIcon(
                                      file.split('/').last,
                                      size: 24,
                                    ),
                              onTap: () async {
                                final storePath =
                                    await DirectoryPath().getPath();
                                final filePath = '$storePath/$file';
                                final tempFile = File(filePath);
                                if (!await tempFile.exists()) {
                                  await Dio().download(
                                    "${RemoteConfigService.baseUrlBucket}/$file",
                                    filePath,
                                    onReceiveProgress: (count, total) {
                                      progress.value = count / total;
                                    },
                                  );
                                  controller.update();
                                } else {
                                  OpenFilex.open(filePath);
                                }
                              },
                            );
                          }, 0.0.obs);
                        },
                      );
                    }),
                  ),
                  const Gap(kSpace * 2),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: kPadding ),
                    child: TextFormField(
                      expands: false,
                      maxLines: null,
                      controller: controller.noteByManagerController,
                      textAlign: TextAlign.start,
                      onTapOutside: (event) {
                        Get.focusScope?.unfocus();
                      },
                      readOnly: !(Get.arguments == true &&
                          controller.leaveData.value!.status == LeaveStatus.pending),
                      decoration: InputDecoration(
                        labelText: 'note_by_manager'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                        hintText: 'type_here'.tr,
                        hintStyle: const TextStyle(
                          fontSize: kFontSize - 2,
                        ),
                        contentPadding: const EdgeInsets.only(left: 16.0, top: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        onEmpty: const NoRecordsFoundWidget(),
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
      ),
      bottomSheet: Obx(() {
        if (controller.leaveData.value != null) {
          if (Get.arguments == true &&
              controller.leaveData.value!.status == LeaveStatus.pending) {
            return Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: kPadding),
              child: SafeArea(
                minimum: const EdgeInsets.symmetric(vertical: kPadding * 2),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: controller.rejectLeave,
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: kPadding * 2,
                                vertical: kPadding * 1.5),
                            backgroundColor: kDangerColor,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(kBorderRadius / 2),
                              side: const BorderSide(
                                color: kDangerColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: Text(
                            "rejected".tr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: kFontSize * 1.1,
                            ),
                          ),
                        ),
                      ),
                      const Gap(kSpace * 2),
                      Expanded(
                        child: TextButton(
                          onPressed: controller.approveLeave,
                          style: TextButton.styleFrom(
                            backgroundColor: kSuccessColor,
                            padding: const EdgeInsets.symmetric(
                                horizontal: kPadding * 2,
                                vertical: kPadding * 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(kBorderRadius / 2),
                            ),
                          ),
                          child: Text(
                            "approved".tr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: kFontSize * 1.1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return Visibility(
            visible:
                controller.leaveData.value!.status == LeaveStatus.pending ||
                    controller.leaveData.value!.status == LeaveStatus.cancelled,
            child: Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: SafeArea(
                minimum: EdgeInsets.only(
                  bottom: GetPlatform.isIOS ? kPadding * 3 : 0,
                  left: kPadding,
                  right: kPadding,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(kPadding),
                  child: KTextButtonWidget(
                    label: controller.leaveData.value!.status ==
                            LeaveStatus.pending
                        ? "cancel".tr
                        : "delete".tr,
                    onPressed: controller.leaveData.value!.status ==
                            LeaveStatus.pending
                        ? controller.cancelLeave
                        : controller.deletedLeave,
                    color: kDangerColor,
                  ),
                ),
              ),
            ),
          );
        }
        return const SizedBox();
      }),
    );
  }

  Widget _dynamicIcon(String filename, double progress, bool exists) {
    if (progress > 0 && progress < 1) {
      return Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 3,
            backgroundColor: Colors.grey.withValues(alpha: 0.4),
            valueColor: const AlwaysStoppedAnimation<Color>(kPrimaryColor),
          ),
          Text(
            "${(progress * 100).toStringAsFixed(0)}%",
            style: const TextStyle(fontSize: 12),
          )
        ],
      );
    } else if (exists) {
      return const Icon(Icons.open_in_new_outlined, color: kPrimaryColor);
    }
    return const Icon(Icons.download);
  }
}

class LeaveTileWidget extends StatelessWidget {
  const LeaveTileWidget({
    required this.label,
    required this.value,
    super.key,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: kPadding * 2, vertical: kPadding * 1.5),
      margin: const EdgeInsets.symmetric(horizontal: kPadding),
      width: Get.width,
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? Colors.grey.withValues(alpha: 0.2)
            : kTextFieldColor,
        borderRadius: BorderRadius.circular(kBorderRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color:
                      Get.isDarkMode ? Colors.white70 : kLabelTextFieldColor)),
          Text(value,
              style: TextStyle(
                  fontSize: kFontSize * 1.06,
                  color: Get.isDarkMode ? Colors.white70 : Colors.black)),
        ],
      ),
    );
  }
}

class LeaveTileStatusWidget extends StatelessWidget {
  const LeaveTileStatusWidget({
    required this.label,
    required this.status,
    super.key,
  });

  final String label;
  final LeaveStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: kPadding * 2, vertical: kPadding * 1.5),
      margin: const EdgeInsets.symmetric(horizontal: kPadding),
      width: Get.width,
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? Colors.grey.withValues(alpha: 0.2)
            : kTextFieldColor,
        borderRadius: BorderRadius.circular(kBorderRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color:
                      Get.isDarkMode ? Colors.white70 : kLabelTextFieldColor)),
          _getStatusText(status)
        ],
      ),
    );
  }

  Text _getStatusText(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.approved:
        return Text("approved".tr,
            style: const TextStyle(
                color: kSuccessColor,
                fontWeight: FontWeight.w600,
                fontSize: kFontSize * 1.07));
      case LeaveStatus.rejected:
        return Text("rejected".tr,
            style: const TextStyle(
                color: kDangerColor,
                fontWeight: FontWeight.w600,
                fontSize: kFontSize * 1.07));
      case LeaveStatus.cancelled:
        return Text("cancel".tr,
            style: const TextStyle(
                color: kInfoColor,
                fontWeight: FontWeight.w600,
                fontSize: kFontSize * 1.07));
      default:
        return Text("pending".tr,
            style: const TextStyle(
                color: kWarningColor,
                fontWeight: FontWeight.w600,
                fontSize: kFontSize * 1.07));
    }
  }
}
