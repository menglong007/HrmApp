import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';

class LeaveView extends GetView<LeaveController> {
  const LeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (context) {
          final TabController tabController = DefaultTabController.of(context);
          tabController.addListener(() {
            if (!tabController.indexIsChanging) {
              controller.selectIndex.value = tabController.index;
              controller.getLeave();
            }
          });
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text('leave'.tr),
              actions: <Widget> [
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () async {
                    await Get.bottomSheet(
                      backgroundColor: Get.isDarkMode ? Theme.of(context).cardColor : Colors.white,
                      useRootNavigator: true,
                      Container(
                        padding: const EdgeInsets.all(kPadding * 2),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column (
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget> [
                                SizedBox(
                                  width: Get.width,
                                  child: const Text(
                                    "Year",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontSize: kFontSize * 1.1,
                                    ),
                                  ),
                                ),
                                Obx(() {
                                  return Wrap(
                                    spacing: 6,
                                    runAlignment: WrapAlignment.end,
                                    alignment: WrapAlignment.end,
                                    children: List.generate(controller.getYearList.length, (index) {
                                      final year = controller.getYearList[index];
                                      return ChoiceChip(
                                        label: Text(year.toString()),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(kBorderRadius),
                                          side: const BorderSide(color: kInfoColor),
                                        ),
                                        selected: controller.yearFilter.value == year,
                                        onSelected: (bool selected) {
                                          controller.yearFilter.value = year;
                                        },
                                      );
                                    }),
                                  );
                                }),
                                SizedBox(
                                  width: Get.width,
                                  child: const Text(
                                    "Month",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontSize: kFontSize * 1.1,
                                    ),
                                  ),
                                ),
                                Obx(() {
                                  return Wrap(
                                    spacing: 6,
                                    runAlignment: WrapAlignment.start,
                                    alignment: WrapAlignment.start,
                                    children: List.generate(controller.getMonthList.length, (index) {
                                      final month = controller.getMonthList[index];
                                      return ChoiceChip(
                                        label: Text(month),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(kBorderRadius),
                                          side: const BorderSide(
                                            color: kInfoColor,
                                          ),
                                        ),
                                        selected: controller.monthFilter.value == month,
                                        onSelected: (bool selected) {
                                          controller.monthFilter.value = month;
                                        },
                                      );
                                    }),
                                  );
                                }),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                controller.getLeave();
                                Get.back();
                              },
                              child: const Text("Apply"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
              bottom: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                physics: const NeverScrollableScrollPhysics(),
                tabs: <Tab> [
                  Tab(text: "personal".trParams({ "name": "leave".tr })),
                  Tab(text: "team".trParams({ "name": "leave".tr }),),
                ],
              ),
            ),
            body:Obx(() {
              if(controller.isLoading.isTrue) {
                return const LoadingWidget();
              }
              if(controller.leaveList.isEmpty) {
                return NoRecordsFoundWidget(
                  onRefresh: controller.getLeave,
                );
              }
              final state = controller.leaveList;
              return TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                children: <Widget> [
                  ListView(
                    physics: const BouncingScrollPhysics(),
                    children: List.generate(state.length, (index) {
                      final data = state[index];
                      return FormTileWidget(
                        leave: data,
                        onTap: () async {
                          final result = await Get.toNamed(HomeRoute.leaveDetail(data.id), arguments: false);
                          if(result == true) controller.getLeave();
                        },
                      );
                    }),
                  ),
                  ListView(
                    physics: const BouncingScrollPhysics(),
                    children: List.generate(state.length, (index) {
                      final data = state[index];
                      return FormTileWidget(
                        leave: data,
                        onTap: () async {
                          final result = await Get.toNamed(HomeRoute.leaveDetail(data.id), arguments: true);
                          if(result == true) controller.getLeave();
                        },
                      );
                    }),
                  )
                ],
              );
            },),
            floatingActionButton: Obx(() {
              return ZoomOut(
                animate: controller.selectIndex.value == 1,
                duration: const Duration(milliseconds: 300),
                child: FloatingActionButton(
                  backgroundColor: kPrimaryColor,
                  onPressed: () async {
                    // final result = await Get.toNamed(HomeRoute.leaveForm);
                    Get.to(() => const LeaveFormView(),
                      binding: LeaveFormBinding(),
                      fullscreenDialog: true,
                      transition: Transition.topLevel
                    );
                  },
                  child: const Icon(Icons.add, color: Colors.white, size: kIconSize + 8,),
                ),
              );
            }),
          );
        }
      ),
    );
  }
}