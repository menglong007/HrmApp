import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:google_fonts/google_fonts.dart';

class DeletedAccountView extends GetView<DeletedAccountController> {
  const DeletedAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("deleted-account".tr),
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarColor: Get.isDarkMode ? Colors.black : Theme.of(context).scaffoldBackgroundColor,
          statusBarIconBrightness: Get.isDarkMode ? Brightness.light : Brightness.dark,
        ),
      ),
      body: Column(
        children: <Widget> [
          RichText(
            text: TextSpan(
              children: <TextSpan> [
                TextSpan(
                  text: 'text-confirm'.tr,
                  style:  Get.locale?.languageCode == "en" ? const TextStyle(color: Colors.black54, fontSize: kFontSize) : GoogleFonts.battambang(
                    color: Colors.black54,
                    fontSize: kFontSize * 1.15,
                  ),
                ),
                TextSpan(
                  text: '\n\n${'text-type'.tr}',
                  style:  Get.locale?.languageCode == "en" ? const TextStyle(color: Colors.black54, fontSize: kFontSize) : GoogleFonts.battambang(
                    color: Colors.black54,
                    fontSize: kFontSize * 1.15,
                  ),
                ),
                TextSpan(
                  text: '"CONFIRM"',
                  style: TextStyle(color: Colors.redAccent.shade200, fontSize: kFontSize, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const Gap(kSpace * 2),
          Obx(() {
            return TextFormField(
              style: GoogleFonts.rubik(
                fontWeight: FontWeight.w500,
                color: controller.borderColor.value == Colors.grey.shade200 ? Colors.grey.shade500 : controller.borderColor.value,
              ),
              onTapOutside: (e) => Get.focusScope?.unfocus(),
              onChanged: controller.updateBorderColor,
              controller: controller.textEditingController,
              decoration: InputDecoration(
                hintText: "CONFIRM",
                hintStyle: GoogleFonts.rubik(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade400,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 1.6,
                    color: controller.borderColor.value,
                  ),
                  borderRadius: controller.borderColor.value == Colors.grey.shade200 ? const BorderRadius.all(Radius.circular(kBorderRadius)) : const BorderRadius.all(Radius.circular(kBorderRadius * 1.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: const BorderRadius.all(Radius.circular(kBorderRadius * 1.5)),
                  borderSide: BorderSide(
                    width: 1.6,
                    color: controller.borderColor.value,
                  ),
                ),
              ),
            );
          }),
          const Gap(kSpace * 2),
          Obx(() {
            return KTextButtonWidget(
              label: "deleted-account".tr,
              color: controller.borderColor.value == Colors.grey.shade200 ? kInfoColor : kDangerColor,
              onPressed: () {
                if(controller.textEditingController.text == "CONFIRM") {
                  controller.onDeletedAccount();
                }
              },
            );
          })
        ],
      ).paddingAll(kPadding * 2),
    );
  }
}
