import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:file_icon/file_icon.dart';
import 'package:intl/intl.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';

class LeaveFormView extends GetView<LeaveFormController> {
  const LeaveFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('leave_form'.tr),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(Icons.close_rounded)
          ),
          Gap(kSpace),
        ],
      ),
      body: controller.obx((state) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: kPadding,
              horizontal: kPadding,
            ),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: <Widget> [
                  DatePickerFieldWidget(
                    label: 'from_date'.tr,
                    hintText: 'dd/mm/yyyy',
                    controllerInput: controller.fromDateString,
                    onTap: () async {
                      final DateTime now = DateTime.now();
                      final DateTime initialDateTime = DateTime(now.year, now.month, now.day, 8, 0);
                      final DateTime? picked = await showOmniDateTimePicker(
                        context: context,
                        firstDate: initialDateTime,
                        lastDate: DateTime(now.year + 1),
                        initialDate: DateTime(now.year, now.month, now.day, 8, 0),
                        is24HourMode: false,
                        borderRadius: BorderRadius.circular(kBorderRadius / 2),
                      );
                      if (picked != null) {
                        controller.fromDateString.text = DateFormat('E, dd MMMM yyyy , hh:mm aaa').format(picked);
                        controller.fromDateController.text = DateFormat('dd/MM/yyyy HH:mm:ss').format(picked).toString();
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
                      final DateTime initialDateTime = DateTime(now.year, now.month, now.day, 8, 0);
                      final DateTime? picked = await showOmniDateTimePicker(
                        context: context,
                        firstDate: initialDateTime,
                        lastDate: DateTime(now.year + 1),
                        initialDate:  DateTime(now.year, now.month, now.day, 17, 0),
                        is24HourMode: false,
                        borderRadius: BorderRadius.circular(kBorderRadius / 2),
                      );
                      if (picked != null) {
                        controller.toDateString.text = DateFormat('E, dd MMMM yyyy , hh:mm aaa').format(picked);
                        controller.toDateController.text = DateFormat('dd/MM/yyyy HH:mm:ss').format(picked).toString();
                      }
                    },
                  ),
                  const Gap(kSpace * 2),
                  TextFormField(
                    expands: false,
                    textAlign: TextAlign.start,
                    controller: controller.amountController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      if(num.parse(controller.amountController.text) <= 0) {
                        return 'Amount must be larger than 0';
                      }
                      return null;
                    },
                    onTapOutside: (event) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'amount'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'ex: 1.5, 2.5',
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ),
                  const Gap(kSpace * 2),
                  Obx(() {
                    return DropdownButtonFormField(
                      dropdownColor: kBgPrimary,
                      decoration: InputDecoration(
                        labelText: 'type_leave'.tr,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: kPrimaryColor),
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                      ),
                      value: controller.typeOfLeaveValue.value,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                      ),
                      onChanged: (LeaveTypeModel? value) {
                        controller.typeOfLeaveValue.value = value;
                      },
                      items: state?.map<DropdownMenuItem<LeaveTypeModel>>((LeaveTypeModel value) {
                        return DropdownMenuItem<LeaveTypeModel>(
                          value: value,
                          child: Text(value.name),
                        );
                      }).toList(),
                    );
                  }),
                  const Gap(kSpace * 2),
                  TextFormField(
                    expands: false,
                    maxLines: null,
                    controller: controller.reasonController,
                    textAlign: TextAlign.start,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      }
                      return null;
                    },
                    onTapOutside: (event) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'reason'.tr,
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
                  const Gap(kSpace),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() {
                        final numFile = controller.listAttachment.value.length.clamp(0, 4);
                        return RichText(
                          text: TextSpan(
                            text: 'attachment'.tr,
                            style: const TextStyle(
                              color: Colors.black54
                            ),
                            children: [
                              TextSpan(text: " (${numFile}/4)"),
                            ],
                          ),
                        );
                      }),
                      IconButton(
                          onPressed: controller.onSelectAttachment,
                          icon: const Icon(Icons.add, color: kPrimaryColor,)
                      ),
                    ],
                  ),
                  Obx(() {
                    return Column(
                      children: ListTile.divideTiles(
                          context: context,
                          tiles: List.generate(controller.listAttachment.value.length, (index) {
                            final file = controller.listAttachment.value[index];
                            return ListTile(
                              title: Text(file.path.split('/').last),
                              visualDensity: const VisualDensity(vertical: 3),
                              trailing: IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  controller.listAttachment.value.removeAt(index);
                                  controller.listAttachment.refresh();
                                },
                              ),
                              leading: file.path.split('/').last.isImage() ? Image.file(file, width: 50, height: 50,) : FileIcon(
                                file.path.split('/').last,
                                size: 24,
                              ),
                            );
                          })
                      ).toList(),
                    );
                  }),
                  const Gap(kSpace * 10),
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
                  label: "submit".tr,
                  onPressed: () {
                    if (controller.formKey.currentState!.validate()) {
                      controller.requestLeave();
                    }
                  },
                  color: kPrimaryColor,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
