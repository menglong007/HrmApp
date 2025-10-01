import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class MeView extends GetView<MeController> {
  const MeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text(
          "profile".tr,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: controller.obx(
        (state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileListTileWidget(profile: state!),
              ListTile(
                tileColor: Colors.grey.withValues(alpha: 0.09),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kBorderRadius),
                ),
                title: Text(state.staff?.position ?? "non-staff".tr),
              ).paddingSymmetric(horizontal: kPadding * 2, vertical: kPadding * 1.5),
              Column(
                children: [
                  ListTile(
                    tileColor: Colors.grey.withValues(alpha: 0.09),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(kBorderRadius),
                        topRight: Radius.circular(kBorderRadius),
                      )
                    ),
                    leading: const Icon(Icons.account_circle_outlined),
                    title: Text("edit_profile".tr),
                    trailing: Transform.flip(
                      flipX: true,
                      child: const Icon(Icons.arrow_back_ios_sharp),
                    ),
                    onTap: () => Get.toNamed(MeRoute.editProfile),
                  ),
                  ListTile(
                    tileColor: Colors.grey.withValues(alpha: 0.09),
                    leading: const Icon(Icons.language),
                    title: Text("language".tr),
                    trailing: Text("${Get.locale?.languageCode.tr}"),
                    onTap: () => controller.showLanguage(Get.locale?.languageCode),
                  ),
                  ListTile(
                    tileColor: Colors.grey.withValues(alpha: 0.09),
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text("privacy_policy".tr),
                    trailing: Transform.flip(
                      flipX: true,
                      child: const Icon(Icons.arrow_back_ios_sharp),
                    ),
                    onTap: () {
                      Get.toNamed(MeRoute.privacyPolicy);
                    },
                  ),
                  ListTile(
                    tileColor: Colors.grey.withValues(alpha: 0.09),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(kBorderRadius),
                        bottomRight: Radius.circular(kBorderRadius),
                      ),
                    ),
                    leading: const Icon(Icons.logout, color: kDangerColor),
                    title: Text("sign_out".tr, style: const TextStyle(color: kDangerColor)),
                    trailing: Transform.flip(
                      flipX: true,
                      child: const Icon(Icons.arrow_back_ios_sharp),
                    ),
                    onTap: controller.onLogout,
                  ),
                ],
              ).paddingSymmetric(horizontal: kPadding * 2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: kMargin * 2),
                  ListTile(
                    tileColor: Colors.grey.withValues(alpha: 0.09),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kBorderRadius),
                    ),
                    leading: const Icon(Icons.delete_forever, color: kDangerColor),
                    title: Text("deleted-account".tr, style: const TextStyle(color: kDangerColor)),
                    visualDensity: const VisualDensity(vertical: 2),
                    trailing: Transform.flip(
                      flipX: true,
                      child: const Icon(Icons.arrow_back_ios_sharp),
                    ),
                    onTap: () => Get.toNamed(MeRoute.deleteAccount),
                  ).paddingSymmetric(horizontal: kPadding * 2),
                  const Gap(kSpace),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kPadding * 2,
                      vertical: kPadding,
                    ),
                    child: Text(
                      "V${controller.version}",
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: kFontSize * 0.9,
                        color: Colors.black87.withValues(alpha: 0.8),
                      ),
                    ),
                  )
                ],
              )
            ],
          );
        },
        onEmpty: NoRecordsFoundWidget(onRefresh: controller.fetchProfile),
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
      ),
    );
  }
}
