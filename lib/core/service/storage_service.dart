import 'package:flutter/material.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../pages/home/home_model.dart';

const String _token = 'token';
const String _profile = 'profile';
const String _tokenId = 'token_id';
const String _language = 'language';
const String _theme = 'theme';

class StorageService extends GetxService {
  final _box = GetStorage();
  final _loggedIn = RxBool(false);
  final sub = "".obs;

  @override
  Future<void> onInit() async {
    _loggedIn.value = token != null;
    if (!_loggedIn.value) {
      await _box.erase();
    }
    sub.value = await FlutterUdid.udid;
    super.onInit();
  }

  Future<void> setToken(String token) async {
    await _box.write(_token, token);
    _loggedIn.value = true;
  }

  Future<void> setRefreshToken(String token) async {
    await _box.write(_token, token);
  }

  Future<void> setTokenId(String tokenId) async {
    await _box.write(_tokenId, tokenId);
    _loggedIn.value = true;
  }

  String? get token => _box.read(_token);

  String? get tokenId => _box.read(_tokenId);

  bool get isLoggedIn => _loggedIn.value;

  void removeToken() {
    _box.remove(_token);
  }

  // Profile
  Future<void> setProfile(Map<String, dynamic> profile) async {
    await _box.write(_profile, profile);
  }

  MyProfileModel? get profile => _box.read(_profile) == null
      ? null
      : MyProfileModel.fromJson(_box.read(_profile));

  // Auth 0
  Future<void> getLoggedIn() async {
    _loggedIn.value = token != null;
  }

  Future<void> setLogout() async {
    await _box.remove(_token);
    _loggedIn.value = false;
  }

  // Language
  Locale? getLocal() {
    final myLocale = _box.read(_language);
    if (myLocale == null) return Locale('kh', 'CM');
    return Locale(myLocale['code'], myLocale['country']);
  }

  Future<void> setLocale({required Locale language}) async {
    final map = {
      "code": language.languageCode,
      "country": language.countryCode,
    };
    await _box.write(_language, map);
  }

  ThemeMode getTheme() {
    final myTheme = _box.read(_theme);
    switch (myTheme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }

  String get getThemeName => _box.read(_theme) ?? "system";

  Future<void> setTheme({required ThemeMode mode}) async {
    switch (mode) {
      case ThemeMode.light:
        await _box.write(_theme, 'light');
      case ThemeMode.dark:
        await _box.write(_theme, 'dark');
      default:
        await _box.write(_theme, 'system');
    }
  }
}
