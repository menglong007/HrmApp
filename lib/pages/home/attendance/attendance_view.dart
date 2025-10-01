import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('attendance'.tr),
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(HomeRoute.report, arguments: Get.arguments);
            },
            child: Text("history".tr),
          )
        ],
      ),
      body: Obx(() {
        if(controller.isLoadingAttendance.isTrue) {
          return const LoadingWidget();
        }
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(kPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget> [
                CardAttendanceWidget(
                  date: DateFormat("dd/MM/yyyy").format(DateTime.now()),
                  list: controller.listToday.value,
                ),

                const Gap(kSpace * 2),
                const ListLocationWidget(),
                Gap(Get.height * 0.07),
                Visibility(
                  visible: controller.listLocation.value.isNotEmpty,
                  child: Center(
                    child: CheckWidget(
                      onTap: controller.onSubmit,
                      text: controller.isCheckOut ? "check_out".tr : "check_in".tr,
                      color: controller.isCheckOut ? Colors.red : kPrimaryColor,
                    ),
                  ),
                )
              ],
            ),
          ).paddingSymmetric(horizontal: kPadding),
        );
      }),
    );
  }
}