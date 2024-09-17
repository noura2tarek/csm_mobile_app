import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  //-- flutter secure storage --//
  static const storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accountName: AppleOptions.defaultAccountName,
    ),
  );

  // read method //
  static Future<String?> read({required String key}) async {
    return await storage.read(key: key);
  }
 // write method -- store in local storage //
  static Future<void> write(
      {required String key, required String value}) async {
    return await storage.write(key: key, value: value);
  }
}
