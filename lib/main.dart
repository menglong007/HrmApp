import 'dart:ui';
import 'package:hrm_system/firebase_options.dart';
import 'package:hrm_system/xcore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await NotificationService().requestPermissionNotification();
  await RemoteConfigService().initConfig();
  await initService();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

Future<void> initService() async {
  await GetStorage.init();
  Get.lazyPut(() => StorageService());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: GetMaterialApp(
        translations: LocalString(),
        locale: Get.find<StorageService>().getLocal(),
        fallbackLocale: const Locale('en', 'US'),
        debugShowCheckedModeBanner: false,
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.mouse,
            PointerDeviceKind.touch,
            PointerDeviceKind.stylus,
            PointerDeviceKind.unknown
          },
        ),
        theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: kPrimaryColor,
          scaffoldBackgroundColor: Colors.white,
          textTheme: Get.locale?.languageCode == "en"
              ? GoogleFonts.robotoTextTheme(
                  ThemeData(brightness: Brightness.light).textTheme)
              : GoogleFonts.battambangTextTheme(
                  ThemeData(brightness: Brightness.light).textTheme),
          cardColor: kBgPrimary,
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: kBgPrimary,
            indicatorColor: kPrimaryColor.withValues(alpha: 0.8),
            surfaceTintColor: kBgPrimary,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          ),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: kPrimaryColor,
            elevation: 0,
            centerTitle: true,
          ),
          tabBarTheme: const TabBarThemeData(
            indicatorSize: TabBarIndicatorSize.tab,
          ),
          inputDecorationTheme: InputDecorationTheme(
            labelStyle: GoogleFonts.roboto(
              color: Colors.grey,
              fontStyle: FontStyle.normal,
              fontSize: kFontSize,
              letterSpacing: 0.15,
            ),
            hintStyle: GoogleFonts.roboto(
              color: Colors.grey,
              fontStyle: FontStyle.normal,
              letterSpacing: 0.15,
            ),
            filled: true,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            fillColor: Colors.black12.withValues(alpha: 0.03),
            enabledBorder: const OutlineInputBorder(
              borderRadius:
                  BorderRadius.all(Radius.circular(kBorderRadius / 2)),
              borderSide: BorderSide(color: Colors.transparent, width: 0),
            ),
            border: const OutlineInputBorder(
              borderRadius:
                  BorderRadius.all(Radius.circular(kBorderRadius / 2)),
              borderSide: BorderSide(
                color: kInfoColor,
                width: 1.5,
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius:
                  BorderRadius.all(Radius.circular(kBorderRadius / 2)),
              borderSide: BorderSide(
                color: kPrimaryColor,
                width: 1.5,
              ),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
              side: const WidgetStatePropertyAll(
                BorderSide.none,
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kBorderRadius),
                  side: const BorderSide(color: Colors.red),
                ),
              ),
              elevation: const WidgetStatePropertyAll(0.0),
              backgroundColor: const WidgetStatePropertyAll(kPrimaryColor),
              textStyle: const WidgetStatePropertyAll(
                TextStyle(
                  color: Colors.yellow,
                ),
              ),
            ),
          ),
        ),
        darkTheme: darkTheme,
        themeMode: ThemeMode.light,
        defaultTransition: Transition.native,
        initialRoute: PagesRoute.splashScreen,
        getPages: PagesRoute.routes,
        initialBinding: PagesBinding(),
      ),
    );
  }
}
