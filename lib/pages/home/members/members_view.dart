import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MembersView extends GetView<MembersController> {
  const MembersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('member'.tr),
        actions: [
          Get.arguments?["type"] == "schedule"
              ? const SizedBox()
              : TextButton(
                  onPressed: () {
                    Get.toNamed(HomeRoute.allMembers);
                  },
                  child: Text('all-member'.tr),
                ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }
        if (controller.members.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.getMembers,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: List.generate(
              controller.members.value.length,
              (index) {
                final member = controller.members.value[index];
                return ListTileProfileMemberWidget(
                  key: ValueKey(member.staffId),
                  title: member.staff,
                  urlImage: member.photo,
                  subtitle: member.position,
                  onAttendance: () {
                    if (Get.arguments?["type"] == "schedule") {
                      Get.toNamed(HomeRoute.schedule(member.staffId));
                      return;
                    }
                    Get.toNamed(HomeRoute.attendance,
                        arguments: {"staffId": member.staffId});
                  },
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
