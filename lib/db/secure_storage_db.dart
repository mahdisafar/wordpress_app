import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/woocomerce/loginmodal.dart' show Loginmodal;

class SecureStorageDb {
  FlutterSecureStorage storage = FlutterSecureStorage(
      aOptions: AndroidOptions(
    encryptedSharedPreferences: true,
  ));
  String message = "";
  Future<void> saveLoginDetail(Loginmodal user) async {
    try {
      await storage.write(
          key: 'LoginDetail', value: jsonEncode(user.toFullJson()));
    } catch (e) {
      message = "  ارور در ذخیره لاگین $e";
    }
  }

  Future<Loginmodal?> getLoginDetails() async {
    String? loginDetails;
    try {
      loginDetails = await storage.read(
        key: 'LoginDetail',
      );
      if (loginDetails != null && loginDetails.isNotEmpty) {
        return Loginmodal.fromJson(jsonDecode(loginDetails));
      }
    } catch (e) {
      message = "ارور در بارگذاری لاگین $e";
    }
    return null;
  }

  Future<bool> isLoggedin() async {
    String? value = await storage.read(key: 'LoginDetail');
    return value != null ? true : false;
  }

  Future<void> logOut() async {
    await storage.delete(key: 'LoginDetail');
  }
}
