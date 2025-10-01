import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class InputTileWidget extends StatelessWidget {
  const InputTileWidget({
    required this.label,
    required this.value,
    this.backgroundColor,
    super.key,
  });
  final String label;
  final String value;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding),
      margin: const EdgeInsets.symmetric(horizontal: kPadding),
      width: Get.width,
      decoration: BoxDecoration(
        color: backgroundColor ?? kTextFieldColor,
        borderRadius: BorderRadius.circular(kBorderRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget> [
          Text(label, style: TextStyle(color: Get.isDarkMode ? Colors.white : kLabelTextFieldColor), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)),),
          Text(value, style: GoogleFonts.battambang(fontSize: kFontSize * 1.06), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context))),
        ],
      ),
    );
  }
}

class InputTileStatusWidget extends StatelessWidget {
  const InputTileStatusWidget({
    required this.label,
    required this.status,
    super.key,
  });
  final String label;
  final Status status;
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding * 1.5),
      margin: const EdgeInsets.symmetric(horizontal: kPadding),
      width: Get.width,
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.grey.withValues(alpha: 0.2) : kTextFieldColor,
        borderRadius: BorderRadius.circular(kBorderRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Get.isDarkMode ? Colors.white : kLabelTextFieldColor)),
          _getStatusText(status)
        ],
      ),
    );
  }

  Text _getStatusText(Status status) {
    switch (status) {
      case Status.approved:
        return Text("approved".tr, style: const TextStyle(color: kSuccessColor, fontWeight: FontWeight.w600, fontSize: kFontSize * 1.07));
      case Status.reject:
        return Text("rejected".tr, style: const TextStyle(color: kDangerColor, fontWeight: FontWeight.w600, fontSize: kFontSize * 1.07));
      case Status.cancelled:
        return Text("cancel".tr, style: const TextStyle(color: kInfoColor, fontWeight: FontWeight.w600, fontSize: kFontSize * 1.07));
      default:
        return Text("pending".tr, style: const TextStyle(color: kWarningColor, fontWeight: FontWeight.w600, fontSize: kFontSize * 1.07));
    }
  }
}
