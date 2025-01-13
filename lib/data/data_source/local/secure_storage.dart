import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  //-- flutter secure _storage --//
  static AndroidOptions _getAndroidOptions() =>
      const AndroidOptions(
        encryptedSharedPreferences: true,
      );

  static late FlutterSecureStorage _storage;

  SecureStorage._();

  // initialize method
  static init() async {
    _storage = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: IOSOptions(
          accountName: AppleOptions.defaultAccountName,
          accessibility: KeychainAccessibility.first_unlock
      ),
    );
  }

  // read method //
  static Future<String?> read({required String key}) async {
    return await _storage.read(key: key);
  }

  // write method -- store in local _storage //
  static Future<void> write(
      {required String key, required String value}) async {
    return await _storage.write(key: key, value: value);
  }

  // Check if the secure local storage contains a certain value(key) or not
  static Future<bool> checkData({required String key}) async {
    return await _storage.containsKey(key: key);
  }

  // Delete a certain key secure local storage
  static Future<void> deleteData({required String key}) async {
    return await _storage.delete(key: key);
  }

  // Delete all data
  static Future<void> deleteAllData() async {
    return await _storage.deleteAll();
  }
}
