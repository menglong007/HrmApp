import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MyScheduleTileWidget extends StatelessWidget {
  const MyScheduleTileWidget({
    super.key,
    required this.item,
  });
  final MyScheduleModel item;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPadding * 0.5, horizontal: kPadding * 1.5),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(kBorderRadius),
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kBorderRadius),
          ),
          tileColor: Colors.white70,
          title: Text(item.type.tr),
          visualDensity: const VisualDensity(vertical: 3),
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kBorderRadius),
              color: _getStatusColor(item.isWork),
            ),
            child: _getStatusIcon(item.isWork),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget> [
              Text("${"time".tr}: ${item.start} - ${item.end}"),
              Text("${"breakTime".tr}: ${item.breakTime} ${"breakTimeUnit".tr}"),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(bool? isWork) {
    if (isWork == true) return kSuccessColor;
    return kDangerColor;
  }

  Icon _getStatusIcon(bool? isWork) {
    if (isWork == true) return const Icon(Icons.check_circle, color: Colors.white, size: kIconSize + 8,);
    return const Icon(Icons.close, color: Colors.white, size: kIconSize + 8,);
  }
}

