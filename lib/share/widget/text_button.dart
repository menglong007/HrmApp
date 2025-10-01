import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class KTextButtonWidget extends StatelessWidget {
  const KTextButtonWidget({
    super.key,
    this.color,
    this.onPressed,
    this.label,
    this.margin,
  });

  final Color? color;
  final Function()? onPressed;
  final String? label;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      width: Get.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color?.withValues(alpha: 0.8) ?? kPrimaryColor.withValues(alpha: 0.8),
            color ?? kPrimaryColor
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 1],
        ),
        borderRadius: BorderRadius.circular(kBorderRadius * 2),
      ),
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          overlayColor: WidgetStatePropertyAll(Colors.white.withValues(alpha: 0.1)),
          maximumSize:
              const WidgetStatePropertyAll<Size>(Size(double.infinity, 50)),
          minimumSize:
              const WidgetStatePropertyAll<Size>(Size(double.infinity, 50)),
          shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kBorderRadius * 2),
            ),
          ),
        ),
        child: Text(
          label ?? "kTextButtonWidget",
          style: const TextStyle(
            color: Colors.white,
            fontSize: kFontSize * 1.1,
          ),
        ),
      ),
    );
  }
}
