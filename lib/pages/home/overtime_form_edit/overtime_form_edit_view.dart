import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:hrm_system/share/helper/xcore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';

class OvertimeFormEditView extends GetView<OvertimeFormEditController> {
  const OvertimeFormEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text("ot_form".tr),
      ),
      resizeToAvoidBottomInset: false,
      body: controller.obx(
        (state) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(kPadding),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    DatePickerFieldWidget(
                      label: 'date'.tr,
                      hintText: 'dd/mm/yyyy',
                      controllerInput: controller.dateCtl,
                      onTap: () async {
                        final DateTime now = DateTime.now();
                        final List<DateTime?>? picked =
                            await showCalendarDatePicker2Dialog(
                          context: context,
                          config: CalendarDatePicker2WithActionButtonsConfig(
                            calendarType: CalendarDatePicker2Type.single,
                            firstDate: DateTime(now.year),
                            currentDate: now,
                            lastDate: now.add(const Duration(days: 365)),
                            selectedDayHighlightColor:
                                Get.isDarkMode ? kBgPrimary : kPrimaryColor,
                            hideScrollViewTopHeader: false,
                          ),
                          dialogSize: Size(Get.width * 0.8, Get.width * 0.9),
                          borderRadius: BorderRadius.circular(15),
                        );
                        if (picked != null && picked.isNotEmpty) {
                          String formattedDateDisplay =
                              DateFormat.yMMMMd().format(picked.first!);
                          String formattedDateValue =
                              DateFormat('yyyy-MM-dd').format(picked.first!);
                          controller.dateCtl.text = formattedDateDisplay;
                          controller.dateString.text = formattedDateValue;
                        }
                        Get.focusScope?.unfocus();
                      },
                    ),
                    const Gap(kSpace * 2),
                    Row(
                      children: [
                        Expanded(
                          child: TimePickerFieldWidget(
                            hintText: "hh:mm",
                            label: "from_time".tr,
                            controllerInput: controller.fromTime,
                            onTap: () async {
                              var value = KTimeOfDay.fromString(
                                  controller.fromTime.text);
                              final TimeOfDay? picked = await showTimePicker(
                                context: context,
                                initialTime: value,
                                initialEntryMode: TimePickerEntryMode.inputOnly,
                                barrierLabel: "Select Time",
                              );
                              if (picked != null) {
                                controller.fromTime.text =
                                    KTimeOfDay.toText(picked);
                              }
                              Get.focusScope?.unfocus();
                            },
                          ),
                        ),
                        const Gap(kSpace * 2),
                        Expanded(
                          child: TimePickerFieldWidget(
                            hintText: "hh:mm",
                            label: "to_time".tr,
                            controllerInput: controller.toTime,
                            onTap: () async {
                              var value =
                                  KTimeOfDay.fromString(controller.toTime.text);
                              final TimeOfDay? picked = await showTimePicker(
                                context: context,
                                initialTime: value,
                                initialEntryMode: TimePickerEntryMode.inputOnly,
                                barrierLabel: "Select Time",
                              );
                              if (picked != null) {
                                controller.toTime.text =
                                    KTimeOfDay.toText(picked);
                              }
                              Get.focusScope?.unfocus();
                            },
                          ),
                        ),
                      ],
                    ),
                    const Gap(kSpace * 2),
                    TextFormField(
                      textAlign: TextAlign.start,
                      controller: controller.amountTime,
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter some text';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'hour'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                        hintText: 'ex: 3, 2.5',
                        hintStyle: const TextStyle(
                          fontSize: kFontSize - 2,
                        ),
                      ),
                    ),
                    const Gap(kSpace * 2),
                    TextFormField(
                      expands: false,
                      maxLines: 6,
                      textAlign: TextAlign.start,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter some text';
                        }
                        return null;
                      },
                      controller: controller.reasonCtl,
                      decoration: InputDecoration(
                        labelText: 'reason'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                        hintText: 'type_here'.tr,
                        hintStyle: const TextStyle(
                          fontSize: kFontSize - 2,
                        ),
                        contentPadding:
                            const EdgeInsets.only(left: 16.0, top: 16),
                      ),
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: KTextButtonWidget(
        onPressed: () {
          if (controller.formKey.currentState!.validate()) {
            controller.onChangeOverTime();
          }
        },
        label: "submit".tr,
        margin: const EdgeInsets.symmetric(
          horizontal: kPadding,
        ),
      ),
    );
  }
}
