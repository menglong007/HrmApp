import 'package:animate_do/animate_do.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';

class OvertimeView extends GetView<OvertimeController> {
  const OvertimeView({super.key});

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
              controller.getOverTimeList();
            }
          });
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text("ot".tr),
              actions: <Widget> [
                IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () async {
                    await Get.bottomSheet(
                      useRootNavigator: true,
                      backgroundColor: Get.isDarkMode ? Theme.of(context).cardColor : Colors.white,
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
                                            side: const BorderSide(
                                                color: kInfoColor
                                            )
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
                                          side: const BorderSide(color: kInfoColor),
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
                                controller.getOverTimeList();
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
                  Tab(text: "personal".trParams({ "name": "ot".tr })),
                  Tab(text: "team".trParams({ "name": "ot".tr})),
                ],
              ),
            ),
            body: TabBarView(
              physics: const NeverScrollableScrollPhysics(),
              children: [
                SafeArea(
                  child: controller.obx((state) {
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: List.generate(state!.length, (index) {
                          final ot = state[index];
                          return OverTimeTileWidget(
                            overtime: ot,
                            onTap: () async {
                              final result = await Get.toNamed(HomeRoute.overtimeDetail(ot.id), arguments: false);
                              if(result == true) {
                                controller.getOverTimeList();
                              }
                            },
                          );
                        }),
                      ),
                    );
                  },
                    onEmpty: SizedBox(height: Get.height, child: const NoRecordsFoundWidget()),
                    onLoading: const LoadingWidget(),
                    onError: (error) => const ErrorStatusWidget(),
                  ),
                ),
                SafeArea(
                  child: controller.obx((state) {
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: List.generate(state!.length, (index) {
                          final ot = state[index];
                          return OverTimeTileWidget(
                            overtime: ot,
                            onTap: () async {
                              final result = await Get.toNamed(HomeRoute.overtimeDetail(ot.id), arguments: true);
                              if(result == true) {
                                controller.getOverTimeList();
                              }
                            },
                          );
                        },
                        ),
                      ),
                    );
                  },
                    onEmpty: SizedBox(height: Get.height, child: const NoRecordsFoundWidget()),
                    onLoading: const LoadingWidget(),
                    onError: (error) => const ErrorStatusWidget(),
                  ),
                )
              ],
            ),
            floatingActionButton: Obx(() {
              return ZoomOut(
                animate: controller.selectIndex.value == 1,
                duration: const Duration(milliseconds: 300),
                child: FloatingActionButton(
                  backgroundColor: kPrimaryColor,
                  onPressed: () async {
                    final result = await Get.toNamed(HomeRoute.overtimeForm);
                    if(result == true) {
                      controller.getOverTimeList();
                    }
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
