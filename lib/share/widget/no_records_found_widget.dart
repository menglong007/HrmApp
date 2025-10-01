import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class NoRecordsFoundWidget extends StatelessWidget {
  const NoRecordsFoundWidget({super.key,this.onRefresh});
  final Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
          Lottie.asset(
            "assets/lottie/no_data.json",
            addRepaintBoundary: true,
            width: 150,
            height: 140
          ),
          TextButton.icon(
            onPressed: onRefresh,
            icon: Icon(Icons.refresh, color: Get.theme.primaryColor),
            label: Text("no_record".tr, style: TextStyle(color: Get.theme.primaryColor)),
          )
        ],
      )
    );
  }
}
