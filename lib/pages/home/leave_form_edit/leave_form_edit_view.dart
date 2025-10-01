import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';

class LeaveFormEditView extends GetView<LeaveFormEditController> {
  const LeaveFormEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        surfaceTintColor:
            Get.isDarkMode ? null : kPrimaryColor.withValues(alpha: 0.8),
        title: Text('leave_form'.tr),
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
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    Column(
                      children: <Widget>[
                        DatePickerFieldWidget(
                          label: 'from_date'.tr,
                          hintText: 'dd/mm/yyyy',
                          controllerInput: controller.fromDateString,
                          onTap: () async {
                            final DateTime now = DateTime.now();
                            var myD = DateFormat('dd/MM/yyyy hh:mm')
                                .parse(controller.fromDateController.text);
                            if (myD.isBefore(now)) {
                              myD = now;
                            }
                            final DateTime? picked =
                                await showOmniDateTimePicker(
                              context: context,
                              firstDate: now,
                              lastDate: now.add(Duration(days: 365)),
                              initialDate: myD,
                              is24HourMode: false,
                              borderRadius:
                                  BorderRadius.circular(kBorderRadius / 2),
                            );
                            if (picked != null) {
                              controller.fromDateString.text =
                                  DateFormat('E, dd MMMM yyyy , hh:mm aaa')
                                      .format(picked);
                              controller.fromDateController.text =
                                  DateFormat('dd/MM/yyyy HH:mm:ss')
                                      .format(picked)
                                      .toString();
                            }
                          },
                        ),
                        const Gap(kSpace * 2),
                        DatePickerFieldWidget(
                          label: 'to_date'.tr,
                          hintText: 'dd/mm/yyyy',
                          controllerInput: controller.toDateString,
                          onTap: () async {
                            final DateTime now = DateTime.now();
                            var myD = DateFormat('dd/MM/yyyy hh:mm')
                                .parse(controller.toDateController.text);
                            if (myD.isBefore(now)) {
                              myD = now;
                            }
                            final DateTime? picked =
                                await showOmniDateTimePicker(
                              context: context,
                              firstDate: now,
                              lastDate: now.add(Duration(days: 365)),
                              is24HourMode: false,
                              initialDate: myD,
                              borderRadius: BorderRadius.circular(
                                kBorderRadius / 2,
                              ),
                            );
                            if (picked != null) {
                              controller.toDateString.text =
                                  DateFormat('E, dd MMMM yyyy , hh:mm aaa')
                                      .format(picked);
                              controller.toDateController.text =
                                  DateFormat('dd/MM/yyyy HH:mm:ss')
                                      .format(picked)
                                      .toString();
                            }
                          },
                        ),
                        const Gap(kSpace * 2),
                        TextFormField(
                          expands: false,
                          textAlign: TextAlign.start,
                          controller: controller.amountController,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter some text';
                            }
                            if (num.parse(controller.amountController.text) <=
                                0) {
                              return 'Amount must be larger than 0';
                            }
                            return null; // Return null when the field is not empty
                          },
                          onTapOutside: (event) {
                            Get.focusScope?.unfocus();
                          },
                          decoration: InputDecoration(
                            labelText: 'amount'.tr,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(kBorderRadius),
                            ),
                            hintText: 'ex: 1.5, 2.5',
                            hintStyle: const TextStyle(
                              fontSize: kFontSize - 2,
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                          ),
                        ),
                        const Gap(kSpace * 2),
                        Obx(() {
                          return DropdownButtonFormField<LeaveTypeModel>(
                            decoration: InputDecoration(
                              labelText: 'type_leave'.tr,
                            ),
                            dropdownColor: Colors.white,
                            value: controller.selectTypeOfLeaveValue.value,
                            isExpanded: false,
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color:
                                  Get.isDarkMode ? Colors.white : Colors.black,
                            ),
                            onChanged: (LeaveTypeModel? value) {
                              controller.selectTypeOfLeaveValue.value = value;
                            },
                            items: controller.typeOfLeaveValue
                                .map<DropdownMenuItem<LeaveTypeModel>>(
                                    (LeaveTypeModel value) {
                              return DropdownMenuItem<LeaveTypeModel>(
                                value: value,
                                child: Text(value.name),
                              );
                            }).toList(),
                          );
                        }),
                        const Gap(kSpace * 2),
                        TextField(
                          maxLines: null,
                          controller: controller.reasonController,
                          textAlign: TextAlign.start,
                          onTapOutside: (e) {
                            Get.focusScope?.unfocus();
                          },
                          decoration: InputDecoration(
                            labelText: 'reason'.tr,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(kBorderRadius),
                            ),
                            hintText: 'type_here'.tr,
                            hintStyle: const TextStyle(
                              fontSize: kFontSize - 2,
                            ),
                          ),
                        ),
                        const Gap(kSpace),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(() {
                              final numFile = controller
                                  .listAttachment.value.length
                                  .clamp(0, 4);
                              return RichText(
                                text: TextSpan(
                                  text: 'attachment'.tr,
                                  style: const TextStyle(color: Colors.black54),
                                  children: [
                                    TextSpan(text: " ($numFile/4)"),
                                  ],
                                ),
                              );
                            }),
                            IconButton(
                              onPressed: controller.onSelectAttachment,
                              icon: const Icon(
                                Icons.add,
                                color: kPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                        Obx(() {
                          if (controller.listAttachment.value.isEmpty) {
                            return Container();
                          }
                          return ListAttachmentWidget(
                            myFiles: controller.listAttachment.value,
                          );
                        })
                      ],
                    ),
                  ],
                ),
              ),
            ).paddingSymmetric(horizontal: kPadding),
          );
        },
        onEmpty: const NoRecordsFoundWidget(),
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
      ),
      bottomSheet: Obx(() {
        return Visibility(
          visible: controller.isTypesEmpty.isTrue,
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: kPadding),
            child: SafeArea(
              minimum: EdgeInsets.only(
                bottom: GetPlatform.isIOS ? kPadding * 3 : 0,
                left: kPadding,
                right: kPadding,
              ),
              child: Padding(
                padding: const EdgeInsets.all(kPadding),
                child: KTextButtonWidget(
                  label: "update".tr,
                  onPressed: () {
                    if (controller.formKey.currentState!.validate()) {
                      controller.onUpdateLeaveRequest();
                    }
                  },
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
