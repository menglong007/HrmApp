import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:google_fonts/google_fonts.dart';
class PayrollDetailView extends GetView<PayrollDetailController> {
  const PayrollDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(Get.arguments ?? "Payroll Detail", style: const TextStyle(fontWeight: FontWeight.w500)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: controller.downloadFile,
          ),
        ],
      ),
      body: controller.obx((state) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InputTileWidget(
                        label: "name".tr,
                        value: state?.fullname ?? "nan",
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    FittedBox(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding),
                        margin: const EdgeInsets.symmetric(horizontal: kPadding),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(kBorderRadius),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget> [
                            Text("interest_rate".tr, style: TextStyle(color: Get.isDarkMode ?Colors.white : kLabelTextFieldColor), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)),),
                            Text("4000 រៀល/ 1\$", style: GoogleFonts.battambang(fontSize: kFontSize * 1.06), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context))),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                InputTileWidget(
                  label: "roll".tr,
                  value: state?.position ?? "nan",
                  backgroundColor: Get.isDarkMode ? Colors.black12.withValues(alpha: 0.0) : Colors.white,
                ),
                InputTileWidget(
                  label: "date".tr,
                  value: state?.date.toDateFormat() ?? "NAN",
                  backgroundColor: Get.isDarkMode ? Colors.black12.withValues(alpha: 0.0) : Colors.white,
                ),
                Column(
                  children: List.generate(state!.items.length, (index) {
                    final condition = state.items[index];
                    return ListTile(
                      title: Text(condition.name, style: GoogleFonts.battambang(fontSize: kFontSize * 1.2), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context))),
                      leading: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(kBorderRadius / 2),
                          color: Get.isDarkMode ? Colors.grey : kBgPrimary,
                        ),
                        child: Center(child: Text('${index + 1}', style: const TextStyle(color: Colors.black, fontSize: kFontSize * 1.2), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)))),
                      ),
                      trailing: Text(
                        "${condition.amount} ${condition.unit}",
                        style: GoogleFonts.battambang(
                          fontSize: kFontSize * 1.1,
                        ),
                        textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)),
                      ),
                    );
                  }),
                ),
                Column(
                  children: List.generate(state.totalItems.length, (index) {
                    final salary = state.totalItems[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: Text(salary.name, style: GoogleFonts.battambang(fontSize: kFontSize * 1.2),),
                          ),
                          Text(
                            "${salary.amount} \$",
                            style: const TextStyle(
                              fontSize: kFontSize * 1.2,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
                Divider(
                  height: 1,
                  thickness: 2,
                  color: Colors.grey,
                  indent: Get.width * 0.045,
                  endIndent: Get.width * 0.045,
                ),
                ListTile(
                  title: Text(
                    "សរុបចុងក្រោយ",
                    style: GoogleFonts.battambang(
                      fontSize: kFontSize * 1.3,
                      fontWeight: FontWeight.bold,
                      color: Get.isDarkMode ? kBgPrimary : kPrimaryColor,
                    ),
                  ),
                  trailing: Text(
                    "${state.total.toStringAsFixed(2)} \$",
                    style: TextStyle(
                      fontSize: kFontSize * 1.3,
                      fontWeight: FontWeight.bold,
                      color: Get.isDarkMode ? kBgPrimary : kPrimaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
        onLoading: const LoadingWidget(),
        onError: (error) => const ErrorStatusWidget(),
        onEmpty: NoRecordsFoundWidget(
          onRefresh: controller.getPayrollDetail,
        ),
      )
    );
  }
}
