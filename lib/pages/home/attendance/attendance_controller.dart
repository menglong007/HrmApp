import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

class AttendanceController extends GetxController {
  AttendanceController(
      {required this.repository, required this.repositoryStaff});

  @override
  void onInit() async {
    Future.wait([
      getLocation(),
      getToday(),
    ]);
    super.onInit();
  }

  final isArrived = RxBool(true);
  final IAttendanceRepository repository;
  final IAttendanceStaffRepository repositoryStaff;
  final listLocation = Rx<List<LocationModel>>([]);
  final listToday = Rx<List<TableItemModel>>([]);
  final selectLocation = RxInt(0);
  final TextEditingController noteCtl = TextEditingController();
  final homeController = Get.find<HomeController>();

  final isLoadingAttendance = RxBool(true);
  final isLoadingLocation = RxBool(true);
  final isLoading = RxBool(false);

  Future<void> getLocation() async {
    isLoading.value = true;
    final status = await Permission.locationWhenInUse.request();

    if (status.isGranted) {
      try {
        bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          openAppSettings();
          isLoading.value = false;
          return;
        }

        Position position = await Geolocator.getCurrentPosition();
        final result = await repository.getLocation(
          position.latitude,
          position.longitude,
        );

        if (result != null) {
          listLocation.value = result;
          listLocation.refresh();
        }

      } catch (e) {
        openAppSettings();
      }
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }

    isLoading.value = false;
  }


  Future<void> getToday() async {
    noteCtl.clear();
    isLoadingAttendance.value = true;
    final result = Get.arguments != null
        ? await repositoryStaff.getToday(staffId: Get.arguments['staffId'])
        : await repository.getToday();
    if (result != null) {
      listToday(result);
      listToday.refresh();
    }
    isLoadingAttendance.value = false;
  }

  void onSubmit() async {
    if (Get.arguments != null) {
      await checkFor();
    } else {
      await check();
    }
  }

  Future<void> check() async {
    DialogService.loading();
    Position position = await Geolocator.getCurrentPosition();
    final body = CheckModel(
      locationId: listLocation.value[selectLocation.value].id,
      note: null,
      latitude: position.latitude,
      longitude: position.longitude,
    );
    String? result;
    if (isCheckOut) {
      result = await repository.onCheckOut(body);
    } else {
      result = await repository.onCheckIn(body);
    }
    if (result == 'E') {
      final String? text = await onShowReason();
      Position position = await Geolocator.getCurrentPosition();
      final body = CheckModel(
        locationId: listLocation.value[selectLocation.value].id,
        note: text,
        latitude: position.latitude,
        longitude: position.longitude,
      );
      if (isCheckOut) {
        result = await repository.onCheckOut(body);
      } else {
        result = await repository.onCheckIn(body);
      }
    }
    Get.back();
    await getToday();
    homeController.getStatus();
  }

  Future<void> checkFor() async {
    final String? text = await onShowReason();
    Position position = await Geolocator.getCurrentPosition();
    final body = CheckModel(
      locationId: listLocation.value[selectLocation.value].id,
      note: text,
      staffId: Get.arguments['staffId'],
      latitude: position.latitude,
      longitude: position.longitude,
    );
    if (isCheckOut) {
      await repository.onCheckOutFor(body);
    } else {
      await repository.onCheckInFor(body);
    }
    await getToday();
    homeController.getStatus();
  }

  Future<String?> onShowReason() async {
    final textInput = TextEditingController();
    return await Get.dialog(
      AlertDialog(
        backgroundColor: kBgPrimary,
        title: Text(
          "Reason - ហេតុផល",
          style: GoogleFonts.battambang(
            fontSize: kFontSize * 1.2,
            fontWeight: FontWeight.w500,
          ),
        ),
        content: SizedBox(
          width: Get.width,
          child: TextFormField(
            maxLines: 6,
            controller: textInput,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(kPrimaryColor),
              minimumSize: WidgetStatePropertyAll(Size(double.infinity, 50)),
              maximumSize: WidgetStatePropertyAll(Size(double.infinity, 50)),
            ),
            onPressed: () => Get.back(result: textInput.text),
            child: Text(
              isCheckOut ? "check_out".tr : "check_in".tr,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  bool get isCheckOut {
    if (listToday.value.isEmpty) return false;
    return listToday.value.last.type.contains("In");
  }
}
