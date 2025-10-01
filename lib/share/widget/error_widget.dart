import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ErrorStatusWidget extends StatelessWidget {
  const ErrorStatusWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        "assets/lottie/error.json",
        addRepaintBoundary: true,
        width: 350,
        height: 350,
      ),
    );
  }
}
