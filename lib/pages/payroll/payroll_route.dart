
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class PayrollRoute {
  static String payRollDetail(String id) => '/payroll/$id';
  static final routes = [
    GetPage(
      name: payRollDetail(':id'),
      page: () => const PayrollDetailView(),
      binding: PayrollDetailBinding(),
    ),
  ];
}