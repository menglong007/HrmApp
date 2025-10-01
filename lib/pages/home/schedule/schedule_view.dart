import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class ScheduleView extends GetView<ScheduleController> {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('my-schedule'.tr),
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return const LoadingWidget();
        }
        if(controller.schedules.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.getSchedule,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: List.generate(controller.schedules.value.length, (index) {
              final item = controller.schedules.value[index];
              return ScheduleTileWidget(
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