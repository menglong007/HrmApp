import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wheel_chooser/wheel_chooser.dart';
class PayrollView extends GetView<PayrollController> {
  const PayrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "payroll".tr,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: const SizedBox(),
        actions: <Widget> [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white,),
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
                    children: <Widget> [
                      SizedBox(
                        width: Get.width,
                        child: const Text(
                          "Filter Year",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: kFontSize * 1.1,
                            color: Colors.black54,
                          ),),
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
                          controller.fetchPayroll();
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
            children: ListTile.divideTiles(
              context: context,
              tiles: List.generate(controller.listPayroll.value.length, (index) {
                final payroll = controller.listPayroll.value[index];
                return ListTile(
                  title: Text("${"salary_in".tr} ${payroll.date.toMonthName()}"),
                  subtitle: Text(payroll.date.toDateFormat()),
                  leading: const Icon(Icons.attach_money),
                  visualDensity: const VisualDensity(vertical: 3),
                  trailing: Text(
                    "\$${payroll.amount.round().toStringAsFixed(3)}",
                    style: const TextStyle(
                      color: kSuccessColor,
                      fontSize: kFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Get.toNamed(
                      PayrollRoute.payRollDetail(payroll.id),
                      arguments: "${"salary_in".tr} ${payroll.date.toMonthName()}",
                    );
                  },
                );
              }),
            ).toList(),
          ),
        );
      },
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
        onEmpty: NoRecordsFoundWidget(
          onRefresh: controller.fetchPayroll,
        ),
      ),
    );
  }
}
