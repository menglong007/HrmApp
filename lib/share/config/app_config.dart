import 'dart:convert';
import 'package:hrm_system/core/model/xcore.dart';
import 'package:flutter/services.dart';

class AppConfig {

  Future<List<String>> getPartOfDay() async {
    final String jsonString = await rootBundle.loadString('assets/config/config.json');
    final Map<String, dynamic> data = json.decode(jsonString);
    final List<dynamic> partOfDayData = data['part_of_day'];
    return partOfDayData.map((item) => item.toString()).toList();
  }

  Future<List<String>> getTypeOfLeave() async {
    final String jsonString = await rootBundle.loadString('assets/config/config.json');
    final Map<String, dynamic> data = json.decode(jsonString);
    final List<dynamic> partOfDayData = data['type_of_leave'];
    return partOfDayData.map((item) => item.toString()).toList();
  }

  static Future<BaseConfig> getBaseConfig() async {
    final String jsonString = await rootBundle.loadString('assets/config/config.json');
    final Map<String, dynamic> data = json.decode(jsonString);
    return BaseConfig(url: data['api']['url'], version: data['api']['version']);
  }
}
