import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class BorrowSalaryFormEditView extends GetView<BorrowSalaryFormEditController> {
  const BorrowSalaryFormEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('borrow-salary'.tr),
        actions: [
          if (!controller.hideButton())
            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: controller.onRemove,
            ),
        ],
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
                const Gap(kSpace * 2),
                Container(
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
                      Text(
                        'status'.tr,
                        style: TextStyle(
                          color: Get.isDarkMode
                              ? Colors.white70
                              : kLabelTextFieldColor,
                        ),
                      ),
                      _getStatusText(controller.status)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ).paddingSymmetric(horizontal: kPadding),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: controller.hideButton()
          ? const SizedBox()
          : KTextButtonWidget(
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

  Text _getStatusText(num status) {
    switch (status) {
      case 0:
        return Text("rejected".tr,
            style: const TextStyle(
              color: kDangerColor,
              fontWeight: FontWeight.w600,
              fontSize: kFontSize * 1.07,
            ));
      case 1:
        return Text(
          "approved".tr,
          style: const TextStyle(
            color: kSuccessColor,
            fontWeight: FontWeight.w600,
            fontSize: kFontSize * 1.07,
          ),
        );
      case 2:
        return Text(
          "pending".tr,
          style: const TextStyle(
            color: kWarningColor,
            fontWeight: FontWeight.w600,
            fontSize: kFontSize * 1.07,
          ),
        );
      case 3:
        return Text(
          "cancel".tr,
          style: const TextStyle(
            color: kInfoColor,
            fontWeight: FontWeight.w600,
            fontSize: kFontSize * 1.07,
          ),
        );
      default:
        return Text(
          "paid".tr,
          style: const TextStyle(
            color: kLabelTextFieldColor,
            fontWeight: FontWeight.w600,
            fontSize: kFontSize * 1.07,
          ),
        );
    }
  }
}
