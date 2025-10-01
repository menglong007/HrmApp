import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:wheel_chooser/wheel_chooser.dart';

class BorrowSalaryView extends GetView<BorrowSalaryController> {
  const BorrowSalaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text('borrow-salary'.tr),
        actions: <Widget>[
          IconButton(
            icon: const Icon(
              Icons.filter_list,
            ),
            onPressed: () async {
              await Get.bottomSheet(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                            color: Colors.black54,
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
                          initValue: controller.yearFilter.value,
                          reverse: true,
                          onValueChanged: controller.setYearFilter,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          controller.fetch();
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
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }
        if (controller.items.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.fetch,
          );
        }
        return SingleChildScrollView(
          child: Column(
            children: List.generate(
              controller.items.value.length,
              (index) {
                final item = controller.items.value[index];
                return ListTile(
                  title: Text(
                      "${"borrow_salary_in".tr} ${item.date.toMonthName()}"),
                  subtitle: Text(item.date.toDateFormat()),
                  // leading: const Icon(Icons.attach_money),
                  leading: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(kBorderRadius),
                      color: _getStatusColor(item.status),
                    ),
                    child: _getStatusIcon(item.status),
                  ),
                  visualDensity: const VisualDensity(vertical: 3),
                  trailing: Text(
                    "\$${item.amount.round().toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: kSuccessColor,
                      fontSize: kFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () async {
                    final result = await Get.toNamed(
                      HomeRoute.borrowSalaryFormEdit(item.id),
                      arguments: item,
                    );
                    if (result == true) {
                      controller.fetch();
                    }
                  },
                );
              },
            ),
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimaryColor,
        onPressed: () async {
          final result = await Get.toNamed(HomeRoute.borrowSalaryForm);
          if (result == true) {
            controller.fetch();
          }
        },
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: kIconSize + 8,
        ),
      ),
    );
  }

  Color _getStatusColor(num status) {
    switch (status) {
      case 0:
        return kDangerColor;
      case 1:
        return kSuccessColor;
      case 2:
        return kWarningColor;
      case 3:
        return kInfoColor;
      default:
        return kLabelTextFieldColor;
    }
  }

  Icon _getStatusIcon(num status) {
    switch (status) {
      case 0:
        return const Icon(
          Icons.close,
          color: Colors.white,
          size: kIconSize + 8,
        );
      case 1:
        return const Icon(
          Icons.check_circle,
          color: Colors.white,
          size: kIconSize + 8,
        );
      case 2:
        return const Icon(
          Icons.pending,
          color: Colors.white,
          size: kIconSize + 8,
        );
      case 3:
        return const Icon(
          Icons.close,
          color: Colors.white,
          size: kIconSize + 8,
        );
      default:
        return const Icon(
          Icons.paid,
          color: Colors.white,
          size: kIconSize + 8,
        );
    }
  }
}
