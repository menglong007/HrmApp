import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoInternetWidget extends StatelessWidget {
  const NoInternetWidget ({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child:Lottie.asset(
        "assets/lottie/no_internet.json",
        addRepaintBoundary: true,
        width: 300,
        height: 300
      ),
    );
  }
}
