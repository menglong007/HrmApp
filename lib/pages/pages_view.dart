import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PagesView extends GetView<PagesController>{
  const PagesView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Obx(() {
          // if(controller.networkService.isOnline.isFalse) {
          //   return const NoInternetWidget();
          // }
          return IndexedStack(
            index: controller.index.value,
            children: const <Widget>[
                HomeView(),
                // PayrollView(),
                // EvaluationView(),
                MeView(),
              ],
            );
          }
        ),
        bottomNavigationBar: Obx(() {
          return NavigationBar(
            backgroundColor: Theme.of(context).navigationBarTheme.backgroundColor,
            indicatorColor: Theme.of(context).navigationBarTheme.indicatorColor,
            surfaceTintColor: Theme.of(context).navigationBarTheme.surfaceTintColor,
            selectedIndex: controller.index.value,
            onDestinationSelected: controller.onChangeIndex,
            animationDuration: const Duration(milliseconds: 500),
            destinations: <NavigationDestination> [
              NavigationDestination(icon: Icon(Icons.home, color: controller.index.value == 0 ? Colors.white : null,), label: "home".tr),
              // NavigationDestination(icon: Icon(Icons.payments, color: controller.index.value == 1 ? Colors.white : null,), label: "payroll".tr),
              // NavigationDestination(icon: Icon(Icons.fact_check_rounded, color: controller.index.value == 2 ? Colors.white : null,), label: "kpi".tr),
              NavigationDestination(icon: Icon(Icons.account_circle_rounded, color: controller.index.value == 3 ? Colors.white : null,), label: "profile".tr),
            ],
          );
        }),
      ),
    );
  }
}
