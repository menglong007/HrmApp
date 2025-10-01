import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class FormTileWidget extends StatelessWidget {
  const FormTileWidget({
    super.key,
    required this.leave,
    this.onTap,
  });
  final LeaveModel leave;
  final Function()? onTap;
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
          title: Text(leave.startTime.toDateFormat()),
          onTap: onTap,
          visualDensity: const VisualDensity(vertical: 3),
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kBorderRadius),
              color: _getStatusColor(leave.status),
            ),
            child:_getStatusIcon(leave.status),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget> [
              Visibility(
                visible: leave.fullname != null,
                child: Text("${"name".tr}: ${leave.fullname}"),
              ),
              Text("${"amount".tr}: ${leave.amount} ${"day".tr}"),
              _getStatusText(leave.status),
            ],
          ),
          trailing: const Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }

  Widget _getStatusText(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.approved:
        return Text("approved".tr, style: const TextStyle(color: kSuccessColor, fontWeight: FontWeight.bold));
      case LeaveStatus.rejected:
        return Text("rejected".tr, style: const TextStyle(color: kDangerColor, fontWeight: FontWeight.bold));
      case LeaveStatus.cancelled:
        return Text("cancel".tr, style: const TextStyle(color: kInfoColor, fontWeight: FontWeight.bold));
      default:
        return Text("pending".tr, style: const TextStyle(color: kWarningColor, fontWeight: FontWeight.bold));
    }
  }

  Color _getStatusColor(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.approved:
        return kSuccessColor;
      case LeaveStatus.rejected:
        return kDangerColor;
      case LeaveStatus.cancelled:
        return kInfoColor;
      default:
        return kWarningColor;
    }
  }

  Icon _getStatusIcon(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.approved:
        return const Icon(Icons.check_circle, color: Colors.white, size: kIconSize + 8,);
      case LeaveStatus.rejected:
        return const Icon(Icons.close, color: Colors.white, size: kIconSize + 8,);
      case LeaveStatus.cancelled:
        return const Icon(Icons.close, color: Colors.white, size: kIconSize + 8,);
      default:
        return const Icon(Icons.pending, color: Colors.white, size: kIconSize + 8,);
    }
  }
}

