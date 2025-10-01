import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OvertimeDetailView extends GetView<OvertimeDetailController> {
  const OvertimeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ot_detail".tr),
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Get.back(result: true);
          },
        ),
        actions: [
          Visibility(
            visible: Get.arguments != true,
            child: IconButton(
              onPressed: () async {
                final result = await Get.toNamed(
                    HomeRoute.overtimeFormEdit(Get.parameters['id']!));
                if (result == true) {
                  controller.getOvertimeDetail();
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: <Widget>[
                    InputTileWidget(
                      label: "name".tr,
                      value: state!.fullName,
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileWidget(
                      label: "date".tr,
                      value: state.date.toDateFormat(),
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileWidget(
                      label: "time".tr,
                      value: state.times,
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileWidget(
                      label: "requested_at".tr,
                      value: state.createAt.toDateTimeFormat(),
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileWidget(
                      label: "hour".tr,
                      value: state.amountInHours.toString(),
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileWidget(
                      label: "reason".tr,
                      value: state.reason,
                      backgroundColor: Get.isDarkMode
                          ? Colors.grey.withValues(alpha: 0.2)
                          : kTextFieldColor,
                    ),
                    const Gap(kSpace),
                    InputTileStatusWidget(
                      label: 'status'.tr,
                      status: state.status,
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
                        readOnly: !(Get.arguments && state.status == Status.pending),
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
                    const Gap(kSpace * 2),
                  ],
                ),
                Visibility(
                  visible: !Get.arguments,
                  child: Visibility(
                    visible: state.status == Status.pending ||
                        state.status == Status.cancelled,
                    child: SafeArea(
                      minimum:
                          const EdgeInsets.symmetric(vertical: kPadding * 2),
                      child: Padding(
                        padding: const EdgeInsets.all(kPadding),
                        child: KTextButtonWidget(
                          label: state.status == Status.pending
                              ? "cancel".tr
                              : "delete".tr,
                          onPressed: () {
                            if (state.status == Status.pending) {
                              controller.cancelOverTime();
                            } else {
                              controller.deletedOverTime();
                            }
                          },
                          color: kDangerColor,
                        ),
                      ),
                    ),
                  ),
                ),
                if (Get.arguments && state.status == Status.pending)
                  SafeArea(
                    // minimum: const EdgeInsets.symmetric(vertical: kPadding * 2),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: controller.rejectOverTime,
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: kPadding * 2,
                                  vertical: kPadding * 1.5,
                                ),
                                shadowColor: kPrimaryColor,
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
                          const Gap(kSpace * 3),
                          Expanded(
                            child: TextButton(
                              onPressed: controller.acceptOverTime,
                              style: TextButton.styleFrom(
                                backgroundColor: kSuccessColor,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: kPadding * 2,
                                  vertical: kPadding * 1.5,
                                ),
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
                  )
              ],
            ).paddingSymmetric(horizontal: kPadding),
          );
        },
        onEmpty: const NoRecordsFoundWidget(),
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
      ),
    );
  }
}
