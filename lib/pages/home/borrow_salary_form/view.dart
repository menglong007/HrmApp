import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class BorrowSalaryFormView extends GetView<BorrowSalaryFormController> {
  const BorrowSalaryFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('borrow-salary'.tr),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(kPadding),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                TextFormField(
                  textAlign: TextAlign.start,
                  controller: controller.amountCtl,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some text';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'amount'.tr,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(kBorderRadius),
                    ),
                    hintText: 'ex: 50, 100',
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
                    contentPadding: const EdgeInsets.only(left: 16.0, top: 16),
                  ),
                ),
              ],
            ),
          ),
        ).paddingSymmetric(horizontal: kPadding),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: KTextButtonWidget(
        onPressed: () {
          if (controller.formKey.currentState!.validate()) {
            controller.onRequestBorrowSalary();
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
