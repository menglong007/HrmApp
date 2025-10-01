import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class OverTimeTileWidget extends StatelessWidget {
  const OverTimeTileWidget({
    super.key,
    required this.overtime,
    this.onTap,
  });
  final OverTimeModel overtime;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPadding * 0.5, horizontal: kPadding * 1.5),
      child: Material(
        elevation: 2,
        borderRadius: BorderRadius.circular(kBorderRadius),
        child: ListTile(
          tileColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kBorderRadius),
          ),
          title: Text(overtime.date.toDateFormat()),
          onTap: onTap,
          visualDensity: const VisualDensity(vertical: 3),
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kBorderRadius),
              color: _getStatusColor(overtime.status),
            ),
            child:_getStatusIcon(overtime.status),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget> [
              Visibility(
                visible: overtime.fullname != null,
                child: Text("${"name".tr}: ${overtime.fullname}"),
              ),
              Text("${"hour".tr}: ${overtime.amountInHours}"),
              _getStatusText(overtime.status),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getStatusText(Status status) {
    switch (status) {
      case Status.approved:
        return Text("approved".tr, style: const TextStyle(color: kSuccessColor, fontWeight: FontWeight.bold));
      case Status.reject:
        return Text("rejected".tr, style: const TextStyle(color: kDangerColor, fontWeight: FontWeight.bold));
      case Status.cancelled:
        return Text("Cancel".tr, style: const TextStyle(color: kInfoColor, fontWeight: FontWeight.bold));
      default:
        return Text("pending".tr, style: const TextStyle(color: kWarningColor, fontWeight: FontWeight.bold));
    }
  }

  Color _getStatusColor(Status status) {
    switch (status) {
      case Status.approved:
        return kSuccessColor;
      case Status.reject:
        return kDangerColor;
      case Status.cancelled:
        return kInfoColor;
      default:
        return kWarningColor;
    }
  }

  Icon _getStatusIcon(Status status) {
    switch (status) {
      case Status.approved:
        return const Icon(Icons.check_circle, color: Colors.white, size: kIconSize + 8,);
      case Status.reject:
        return const Icon(Icons.close, color: Colors.white, size: kIconSize + 8,);
      case Status.cancelled:
        return const Icon(Icons.close, color: Colors.white, size: kIconSize + 8,);
      default:
        return const Icon(Icons.pending, color: Colors.white, size: kIconSize + 8,);
    }
  }
}

