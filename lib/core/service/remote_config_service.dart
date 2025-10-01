import 'dart:convert';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:toastification/toastification.dart';

import '../model/config_model.dart';

class RemoteConfigService extends GetxService {
  @protected
  final _remoteConfig = FirebaseRemoteConfig.instance;
  static String baseUrl = "https://hrm-api-dev-980906706016.asia-southeast1.run.app";
  static String baseUrlBucket = "https://storage.googleapis.com/desk-public";

  Future<void> initConfig() async {
    final data = await fetchRemoteConfig();
    baseUrl = data.api;
    baseUrlBucket = data.bucket;
  }

  Future<RemoteConfigModel> fetchRemoteConfig() async {
    try {
      await setupRemoteConfig();
      final currentVersion = await getVersion();
      final RemoteConfigValue fetchConfig =
          _remoteConfig.getValue(currentVersion);
      final data = await json.decode(fetchConfig.asString());
      return RemoteConfigModel.fromJson(data);
    } catch (e) {
      debugPrint('Error fetchRemoteConfig: $e');
      Future.delayed(
        const Duration(seconds: 5),
        () {
          toastification.show(
            context: Get.context!,
            type: ToastificationType.error,
            alignment: Alignment.topCenter,
            style: ToastificationStyle.flatColored,
            title: const Text("Oops.."),
            description: Text('Error fetchRemoteConfig: $e'),
            autoCloseDuration: const Duration(seconds: 4),
            showProgressBar: false,
          );
        },
      );
      final currentVersion = await getVersion();
      final localVersion = await getVersionLocal();
      return RemoteConfigModel(
        version: localVersion,
        toVersion: currentVersion,
        forceUpdate: false,
        api: baseUrl,
        bucket: baseUrlBucket,
      );
    }
  }

  Future<String> getVersion() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return 'V${packageInfo.version.replaceAll('.', '')}';
  }

  Future<String> getVersionLocal() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  Future<void> setupRemoteConfig() async {
    final currentVersion = await getVersion();
    final localVersion = await getVersionLocal();
    await _remoteConfig.setDefaults({
      "version": localVersion,
      currentVersion: jsonEncode({
        "version": localVersion,
        "to_version": localVersion,
        "force_update": false,
        "api": baseUrl,
        "bucket": baseUrlBucket,
      }),
    });
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: Duration(seconds: 10),
      minimumFetchInterval: Duration.zero,
    ));
    await _remoteConfig.fetchAndActivate();
  }
}
