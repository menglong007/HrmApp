import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:khmer_date/khmer_date.dart';

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  bool get isKhmer {
    final khmerRegExp = RegExp(r'[\u1780-\u17FF]');
    return khmerRegExp.hasMatch(this);
  }

  bool isImage() {
    final List<String> imageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'bmp'];
    final String extension = toLowerCase().split('.').last;
    return imageExtensions.contains(extension);
  }

  String toRequestDateFormat() {
    final format = DateFormat('dd/MM/yyyy').parse(this);
    return DateFormat("yyyy-MM-dd").format(format);
  }

  String toDateFormat() {
    final format = DateFormat('dd/MM/yyyy').parse(this);
    if(Get.locale?.languageCode == "kh") {
      return KhmerDate.date(format.toString(), format: "ថ្ងៃdddd ទីdd ខែMMM ឆ្នាំyyyy");
    }
    return DateFormat("EE, d MMMM yyyy").format(format);
  }


  String toDateTimeFormat() {
    final format = DateFormat('dd/MM/yyyy hh:mm').parse(this);
    if(Get.locale?.languageCode == "kh") {
      return KhmerDate.date(format.toString(), format: "ថ្ងៃdddd ទីdd ខែMMM ឆ្នាំyyyy, ម៉ោង hr");
    }
    return DateFormat('E, dd MMMM yyyy , hh:mm aaa').format(format);
  }

  String toDateTimeFormat2() {
    final format = DateFormat('dd/MM/yyyy hh:mm').parse(this);
    if(Get.locale?.languageCode == "kh") {
      return KhmerDate.date(format.toString(), format: "ថ្ងៃdddd ទីdd ខែMMM ឆ្នាំyyyy, ម៉ោង hr");
    }
    return DateFormat('E, dd MMMM yyyy , hh:mm aaa').format(format);
  }


  String toTimeFormat() {
    final time = DateFormat('dd/MM/yyyy hh:mm:ss').parse(this);
    if(Get.locale?.languageCode == "kh") {
      return KhmerDate.date(time.toString(), format: "hr");
    }
    return DateFormat.jm().format(time);
  }
  String toMonthName() {
    if(Get.locale?.languageCode == "kh") {
      final format = DateFormat('dd/MM/yyyy').parse(this).toString();
      return KhmerDate.date(format, format: "MMM");
    }
    return DateFormat.MMMM().format(DateFormat('dd/MM/yyyy').parse(this));
  }
}

extension TextExtension on TextStyle {
  TextStyle addFontKhmer() {
    return GoogleFonts.battambang().copyWith(color: color, fontSize: fontSize, fontWeight: fontWeight);
  }

  TextStyle addFontRoboto() {
    return GoogleFonts.roboto().copyWith(color: color, fontSize: fontSize, fontWeight: fontWeight);
  }

  TextStyle addBold() {
    return copyWith(fontWeight: FontWeight.bold);
  }
}
