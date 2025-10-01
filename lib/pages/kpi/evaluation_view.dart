import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:wheel_chooser/wheel_chooser.dart';

class EvaluationView extends GetView<EvaluationController> {
  const EvaluationView({super.key});

  SelfEvaluationController get selfController => Get.find();

  MemberEvaluationController get memberController => Get.find();

  @override
  Widget build(BuildContext context) {
    TabBar tabBar = TabBar(
      physics: const NeverScrollableScrollPhysics(),
      automaticIndicatorColorAdjustment: false,
      tabs: <Tab>[
        Tab(text: "kpi_me".tr),
        Tab(text: "kpi_team".tr),
      ],
    );
    return DefaultTabController(
      length: 2,
      child: Builder(builder: (context) {
        final TabController tabController = DefaultTabController.of(context);
        tabController.addListener(() {
          if (!tabController.indexIsChanging) {
            controller.selectedIndex.value = tabController.index;
          }
        });
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            title: const Text(
              "KPI",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
            ),
            actions: <Widget>[
              IconButton(
                icon: const Icon(
                  Icons.filter_list,
                  color: Colors.white,
                ),
                onPressed: () async {
                  if (controller.selectedIndex.value == 1) {
                    await Get.bottomSheet(
                      backgroundColor: Get.isDarkMode
                          ? Theme.of(context).cardColor
                          : Colors.white,
                      useRootNavigator: true,
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(kBorderRadius * 2),
                      // ),
                      Container(
                        padding: const EdgeInsets.all(kPadding * 2),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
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
                                    children: List.generate(
                                        memberController.getYearList.length,
                                        (index) {
                                      final year =
                                          memberController.getYearList[index];
                                      return ChoiceChip(
                                        label: Text(year.toString()),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                kBorderRadius),
                                            side: const BorderSide(
                                              color: kInfoColor,
                                            )),
                                        selected:
                                            memberController.yearFilter.value ==
                                                year,
                                        onSelected: (bool selected) {
                                          memberController.yearFilter.value =
                                              year;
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
                                    children: List.generate(
                                        memberController.getMonthList.length,
                                        (index) {
                                      final month =
                                          memberController.getMonthList[index];
                                      return ChoiceChip(
                                        label: Text(month),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                kBorderRadius),
                                            side: const BorderSide(
                                                color: kInfoColor)),
                                        selected: memberController
                                                .monthFilter.value ==
                                            month,
                                        onSelected: (bool selected) {
                                          memberController.monthFilter.value =
                                              month;
                                        },
                                      );
                                    }),
                                  );
                                }),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                memberController.getKPI();
                                Get.back();
                              },
                              child: const Text("Apply"),
                            ),
                          ],
                        ),
                      ),
                    );
                    return;
                  }
                  await Get.bottomSheet(
                    backgroundColor: Get.isDarkMode
                        ? Theme.of(context).cardColor
                        : Colors.white,
                    useRootNavigator: true,
                    Container(
                      height: Get.height * 0.3,
                      padding: const EdgeInsets.all(kPadding * 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            width: Get.width,
                            child: const Text(
                              "Filter Year",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: kFontSize * 1.1,
                              ),
                            ),
                          ),
                          Expanded(
                            child: WheelChooser.integer(
                              itemSize: 50,
                              selectTextStyle: const TextStyle(
                                color: kPrimaryColor,
                                fontSize: 20,
                              ),
                              maxValue: DateTime.now().year + 1,
                              minValue: 2023,
                              initValue: selfController.yearFilter.value,
                              reverse: true,
                              onValueChanged: selfController.setYearFilter,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              selfController.getKPI();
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
            bottom: PreferredSize(
              preferredSize: tabBar.preferredSize,
              child: Material(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: tabBar,
              ),
            ),
          ),
          body: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: <Widget>[
              selfController.obx(
                (state) {
                  return SingleChildScrollView(
                    child: Column(
                      children: ListTile.divideTiles(
                        context: context,
                        tiles: List.generate(
                            selfController.listKPI.value.length, (index) {
                          final kpi = selfController.listKPI.value[index];
                          return ListTile(
                            title: Text(kpi.deadline.toDateFormat()),
                            subtitle: Text("${kpi.score} / 120"),
                            leading: const Icon(Icons.checklist),
                            visualDensity: const VisualDensity(vertical: 3),
                            trailing: Text(kpi.status),
                            onTap: () async {
                              final result = await Get.toNamed(
                                PagesRoute.evaluateForm(kpi.id),
                                arguments: {
                                  "date": kpi.deadline.toDateFormat(),
                                  "staffId": null,
                                },
                              );
                              if (result == true) {
                                selfController.getKPI();
                              }
                            },
                          );
                        }),
                      ).toList(),
                    ),
                  );
                },
                onLoading: const LoadingWidget(),
                onEmpty: NoRecordsFoundWidget(
                  onRefresh: selfController.getKPI,
                ),
                onError: (error) => const ErrorStatusWidget(),
              ),
              memberController.obx(
                (state) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: ListTile.divideTiles(
                        context: context,
                        tiles: List.generate(state!.length, (index) {
                          final kpi = state[index];
                          return ListTile(
                            title: Text(kpi.fullname),
                            subtitle: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Text>[
                                Text(kpi.date.toDateFormat()),
                                Text("${kpi.score} / 120"),
                              ],
                            ),
                            leading: const Icon(Icons.checklist),
                            visualDensity: const VisualDensity(vertical: 3),
                            trailing: Text(
                              kpi.status,
                            ),
                            onTap: () async {
                              final result = await Get.toNamed(
                                PagesRoute.evaluateForm(kpi.id),
                                arguments: {
                                  "date": kpi.date.toDateFormat(),
                                  "staffId": kpi.id,
                                },
                              );
                              if (result == true) {
                                memberController.getKPI();
                              }
                            },
                          );
                        }),
                      ).toList(),
                    ),
                  );
                },
                onLoading: const LoadingWidget(),
                onEmpty: NoRecordsFoundWidget(
                  onRefresh: memberController.getKPI,
                ),
                onError: (error) => const ErrorStatusWidget(),
              ),
            ],
          ),
        );
      }),
    );
  }
}
