// import 'dart:async';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class NetworkConnection extends GetxController {
//   final Connectivity connectivity = Connectivity();
//   RxBool isOnline = RxBool(false); // Use RxBool for reactive updates
//
//   late StreamSubscription streamSubscription;
//
//   @override
//   void onInit() {
//     super.onInit();
//     initConnectivity();
//     streamConnectivity();
//   }
//
//   Future<bool> initConnectivity() async {
//     final connectionType = await connectivity.checkConnectivity();
//     isOnline.value = connectionType == ConnectivityResult.mobile ||
//         connectionType == ConnectivityResult.wifi ||
//         connectionType == ConnectivityResult.ethernet;
//     return isOnline.value;
//   }
//
//   Future<void> streamConnectivity() async {
//     streamSubscription = Connectivity()
//         .onConnectivityChanged
//         .listen((List<ConnectivityResult> results) async {
//       for (var result in results) {
//         switch (result) {
//           case ConnectivityResult.mobile:
//           case ConnectivityResult.wifi:
//           case ConnectivityResult.ethernet:
//             isOnline.value = true;
//             await Get.closeCurrentSnackbar();
//             break;
//           case ConnectivityResult.vpn:
//             break;
//           case ConnectivityResult.bluetooth:
//             break;
//           case ConnectivityResult.none:
//             isOnline.value = false;
//             Get.showSnackbar(
//               const GetSnackBar(
//                 title: "No Internet Connection",
//                 message: 'Please check your internet connection and try again.',
//                 icon: Icon(Icons.refresh),
//                 duration: Duration(seconds: 2),
//               ),
//             );
//             break;
//           case ConnectivityResult.other:
//             break;
//         }
//       }
//     });
//     // .listen((ConnectivityResult result) async {
//     // debugPrint('Connectivity Status: $result');
//     // switch (result) {
//     //   case ConnectivityResult.mobile:
//     //   case ConnectivityResult.wifi:
//     //   case ConnectivityResult.ethernet:
//     //     isOnline.value = true;
//     //     await Get.closeCurrentSnackbar();
//     //     break;
//     //   case ConnectivityResult.vpn:
//     //     break;
//     //   case ConnectivityResult.bluetooth:
//     //     break;
//     //   case ConnectivityResult.none:
//     //     isOnline.value = false;
//     //     Get.showSnackbar(
//     //       const GetSnackBar(
//     //         title: "No Internet Connection",
//     //         message: 'Please check your internet connection and try again.',
//     //         icon: Icon(Icons.refresh),
//     //         duration: Duration(seconds: 2),
//     //       ),
//     //     );
//     //     break;
//     //   case ConnectivityResult.other:
//     //     break;
//     // }
//     // });
//   }
//
//   @override
//   void onClose() {
//     super.onClose();
//     streamSubscription.cancel(); // Cancel subscription when done
//   }
// }
