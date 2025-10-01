
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DialogService {
  static Future loading() async {
    return await Get.dialog(
      PopScope(
        canPop: false,
        child: Center(
          child: LoadingAnimationWidget.stretchedDots(
            size: kIconSize * 1.4,
            color: Colors.white,
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

}