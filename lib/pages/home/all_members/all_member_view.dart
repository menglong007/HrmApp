import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AllMembersView extends GetView<AllMembersController> {
  const AllMembersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text('all-member'.tr),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => const SearchViewWidget(), fullscreenDialog: true);
            },
            icon: const Icon(Icons.search),
          ),
          const Gap(kPadding),
        ],
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return const LoadingWidget();
        }
        if(controller.members.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.getMembers,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: List.generate(controller.members.value.length, (index) {
              final member = controller.members.value[index];

              return ListTileProfileAllMemberWidget(
                title: member.staff,
                urlImage: member.photo,
                tileColor: Colors.grey.shade50,
                subtitle: member.position,
              );
             },
            ),
          ),
        );
      }),
    );
  }
}