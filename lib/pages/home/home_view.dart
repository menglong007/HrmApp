import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Container(
          color: Get.isDarkMode
              ? Theme.of(context).scaffoldBackgroundColor
              : kBgPrimary,
          child: const Center(
            child: LoadingWidget(),
          ),
        );
      }
      return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: RichText(
              text: TextSpan(
                text: "welcome_back".tr,
                style: DefaultTextStyle.of(context).style.copyWith(
                      color: Colors.white,
                      fontSize: kFontSize * 1.1,
                    ),
                children: <TextSpan>[
                  TextSpan(
                    text: controller.profile.value?.username,
                    style: DefaultTextStyle.of(context).style.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
            centerTitle: false,
            leading: InkWell(
              onTap: () {
                final pagesController = Get.find<PagesController>();
                pagesController.index(3);
              },
              child: Padding(
                padding: const EdgeInsets.only(left: kPadding),
                child: CircleAvatar(
                  minRadius: kBorderRadius * 2,
                  maxRadius: kBorderRadius * 5,
                  backgroundColor: kBgPrimary,
                  backgroundImage: controller.profile.value?.profile != null
                      ? NetworkImage(controller.profile.value!.profile!)
                      : null,
                  child: controller.profile.value?.profile == null
                      ? const Icon(Icons.person)
                      : null,
                ),
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
                horizontal: kPadding * 1.5, vertical: kPadding * 1.5),
            child: Column(
              children: [
                ListTile(
                  tileColor: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius),
                  ),
                  title: Text("attendance".tr),
                  onTap: () {
                    Get.toNamed(HomeRoute.attendance);
                  },
                  visualDensity: const VisualDensity(vertical: 3),
                  leading: const Icon(
                    Icons.checklist_outlined,
                    size: kIconSize + 8,
                  ),
                  subtitle: Obx(() {
                    return Skeletonizer(
                      enabled: controller.isLoadingStatus.value,
                      containersColor: kPrimaryColor,
                      ignoreContainers: false,
                      child: Text(
                        controller.statusShow.value.status.tr,
                        style: TextStyle(
                          color: controller.statusShow.value.status == "CheckIn"
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: kFontSize,
                        ),
                      ),
                    );
                  }),
                  trailing: const Icon(Icons.arrow_forward_ios),
                ),
                const Gap(kSpace),
                ListTile(
                  tileColor: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius),
                  ),
                  title: Text("leave".tr),
                  onTap: () {
                    Get.toNamed(HomeRoute.leave);
                  },
                  visualDensity: const VisualDensity(vertical: 3),
                  leading: const Icon(
                    Icons.report_outlined,
                    size: kIconSize + 8,
                  ),
                  subtitle: Text("leave_d".tr),
                  trailing: controller.statusShow.value.leave > 0
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.red.shade800,
                              radius: kBorderRadius * 1.4,
                              child: Center(
                                child: Text(
                                  controller.statusShow.value.leave.toString(),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            const Gap(kSpace),
                            const Icon(Icons.arrow_forward_ios),
                          ],
                        )
                      : const Icon(Icons.arrow_forward_ios),
                ),
                const Gap(kSpace),
                ListTile(
                  tileColor: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius),
                  ),
                  title: Text("ot".tr),
                  onTap: () {
                    Get.toNamed(HomeRoute.overtime);
                  },
                  visualDensity: const VisualDensity(vertical: 3),
                  leading: const Icon(
                    Icons.more_time,
                    size: kIconSize + 8,
                  ),
                  subtitle: Text("ot_d".tr),
                  trailing: controller.statusShow.value.overtime > 0
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.red.shade800,
                              radius: kBorderRadius * 1.4,
                              child: Center(
                                child: Text(
                                  controller.statusShow.value.overtime
                                      .toString(),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            const Gap(kSpace),
                            const Icon(Icons.arrow_forward_ios),
                          ],
                        )
                      : const Icon(Icons.arrow_forward_ios),
                ),
                const Gap(kSpace),
                ListTile(
                  tileColor: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius),
                  ),
                  title: Text("my-schedule".tr),
                  onTap: () {
                    Get.toNamed(HomeRoute.mySchedule);
                  },
                  visualDensity: const VisualDensity(vertical: 3),
                  leading: const Icon(
                    Icons.work_history_outlined,
                    size: kIconSize + 8,
                  ),
                  subtitle: Text("my-schedule_d".tr),
                  trailing: const Icon(Icons.arrow_forward_ios),
                ),
                // const Gap(kSpace),
                // ListTile(
                //   tileColor: Theme.of(context).cardColor,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(kBorderRadius),
                //   ),
                //   title: Text("borrow-salary".tr),
                //   onTap: () {
                //     Get.toNamed(HomeRoute.borrowSalary);
                //   },
                //   visualDensity: const VisualDensity(vertical: 3),
                //   leading: const Icon(
                //     Icons.payments,
                //     size: kIconSize + 8,
                //   ),
                //   subtitle: Text("borrow-salary_d".tr),
                //   trailing: const Icon(Icons.arrow_forward_ios),
                // ),
                const Gap(kSpace),
                ListTile(
                  tileColor: Theme.of(context).cardColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius),
                  ),
                  title: Text("member".tr),
                  onTap: () {
                    Get.toNamed(HomeRoute.members);
                  },
                  visualDensity: const VisualDensity(vertical: 3),
                  leading: const Icon(
                    Icons.people_outline,
                    size: kIconSize + 8,
                  ),
                  subtitle: Text("member_d".tr),
                  trailing: const Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ));
    });
  }
}
