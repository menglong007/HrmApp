import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:package_info_plus/package_info_plus.dart';

class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> requestPermissionNotification() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    await _firebaseMessaging.requestPermission();
    Future.delayed(
      const Duration(seconds: 100),
      () async {
        await _firebaseMessaging.subscribeToTopic(packageInfo.version);
      },
    );
  }

  Future<String?> getFirebaseToken() async {
    return await _firebaseMessaging.getToken();
  }
}
