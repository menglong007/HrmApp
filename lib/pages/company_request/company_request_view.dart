import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../core/color.dart';
import '../../core/size.dart';
import 'company_request_controller.dart';

class CompanyRequestView extends GetView<CompanyRequestController> {
  const CompanyRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: ResponsiveBuilder(
        builder: (context, sizingInfo) {
          return SingleChildScrollView(
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: kPadding * 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "sign-up".tr,
                          style: const TextStyle(
                            fontSize: kFontSize * 1.5,
                            color: kPrimaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: kPadding),
                        Text("sign-up-message".tr),
                      ],
                    )
                  ),
                  SizedBox(height: kPadding),
                  TextField(
                    expands: false,
                    controller: controller.companyNameController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'company-name'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'company-name'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  TextField(
                    expands: false,
                    controller: controller.locationController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'address'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'address'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  TextField(
                    expands: false,
                    controller: controller.contactController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'contact'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'contact'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  TextField(
                    expands: false,
                    controller: controller.userNameController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'name'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'name'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  TextField(
                    expands: false,
                    controller: controller.passwordController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'password'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'password'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  TextField(
                    expands: false,
                    controller: controller.cfPasswordController,
                    autocorrect: false,
                    enableSuggestions: false,
                    autofocus: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'confirm-password'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'confirm-password'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  ),

                  SizedBox(height: kPadding * 2),

                  Container(
                    width: double.infinity,
                    height: Get.height * 0.055,
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.03),
                    child: TextButton.icon(
                      onPressed: controller.onSignUp,
                      style: TextButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                      ),
                      label: Text(
                        "sign-up".tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: kFontSize * 0.9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      icon: const Icon(
                        EvaIcons.logIn,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 55.0),
        child: IconButton(
          onPressed: () => controller.showLanguage(Get.locale?.languageCode),
          icon: const Icon(Icons.language),
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      bottomNavigationBar: Container(
        height: 50,
        alignment: Alignment.center,
        child: const Text(''),
      ),
    );
  }
}
