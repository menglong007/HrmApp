import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportView extends GetView<ReportController> {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('history'.tr),
        backgroundColor: Get.isDarkMode ? null : Colors.white,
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
                                    side: const BorderSide( color: kInfoColor ),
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
                          controller.getReport();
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
      ),
      body: controller.obx((state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: state!.map((entry) {
              return Padding(
                padding: const EdgeInsets.all(kPadding),
                child: CardAttendanceWidget(
                  date: entry.date,
                  list: entry.items,
                ),
              );
            }).toList(),
          ),
        ).paddingSymmetric(horizontal: kPadding);
      },
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
        onEmpty: NoRecordsFoundWidget(
          onRefresh: controller.getReport,
        ),
      ),
    );
  }
}
