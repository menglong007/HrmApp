import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';
import 'package:hrm_system/xcore.dart';

class CheckWidget extends StatelessWidget {
  const CheckWidget({super.key, this.onTap, this.onLongTap, required this.text, required this.color});
  final String text;
  final Function()? onTap;
  final Function()? onLongTap;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongTap,
      splashColor: Colors.redAccent,
      hoverColor: Colors.redAccent,
      highlightColor: Colors.redAccent,
      focusColor: Colors.redAccent,
      borderRadius: BorderRadius.circular(100),
      child: RippleAnimation(
        color: color.withValues(alpha: 0.3),
        delay: const Duration(milliseconds: 300),
        repeat: true,
        minRadius: 60,
        ripplesCount: 6,
        duration: const Duration(milliseconds: 6 * 300),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ color, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0, 1],
            ),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            minRadius: 100,
            maxRadius: 100,
            backgroundColor: Colors.transparent,
            child:Text(
              text,
              style: Get.locale?.languageCode == "kh" ? GoogleFonts.battambang(
                color: Colors.white,
                fontSize: kFontSize * 1.2,
                fontWeight: FontWeight.bold,
              ) : GoogleFonts.robotoCondensed(
                color: Colors.white,
                fontSize: kFontSize * 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}