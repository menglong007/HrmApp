import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MyScheduleView extends GetView<MyScheduleController> {
  const MyScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('my-schedule'.tr),
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(HomeRoute.members, arguments: {"type": "schedule"});
            },
            child: Text("member".tr),
          )
        ],
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return const LoadingWidget();
        }
        if(controller.schedules.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.getMySchedule,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: List.generate(controller.schedules.value.length, (index) {
              final item = controller.schedules.value[index];
              return MyScheduleTileWidget(
                key: ValueKey(item.id),
                item: item,
              );
             },
            ),
          ),
        );
      }),
    );
  }
}