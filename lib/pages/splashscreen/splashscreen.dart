import 'dart:async';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreenState extends StatefulWidget {
  const SplashScreenState({super.key});

  @override
  State<SplashScreenState> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreenState> {
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 800), () {
      Get.offNamed(PagesRoute.page);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white, // White background
        body: SafeArea(
          child: Stack(
            children: [
              // Center Logo
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100), // 👈 Rounded image
                  child: Image.asset(
                    "assets/logo.png",
                    width: Get.width * 0.15,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Branding at bottom
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "WorkGo",
                      style: GoogleFonts.istokWeb(
                        fontSize: 20,
                        color: kPrimaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Application",
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
