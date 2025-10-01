import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../core/service/storage_service.dart';
import '../pages/pages_routes.dart';

class MiddleWare extends GetMiddleware {
  @override
  int? get priority => 1;
  final storage = Get.find<StorageService>();

  @override
  RouteSettings? redirect(String? route) {
    if (!storage.isLoggedIn) {
      return const RouteSettings(name: PagesRoute.signIn);
    }
    return null;
  }
}