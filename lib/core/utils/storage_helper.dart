import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageHelper {
  final storage = const FlutterSecureStorage(
      aOptions: AndroidOptions(
    encryptedSharedPreferences: true,
  ));

  Future<void> saveToken(String token) async {
    await storage.write(key: "token", value: token);
  }

  Future<String?> getToken() async {
    return await storage.read(key: "token");
  }

  Future<void> deleteToken() async {
    await storage.delete(key: "token");
  }

  Future<void> saveUserId(int id) async {
    await storage.write(key: "userId", value: id.toString());
  }

  Future<String?> getUserId() async {
    return await storage.read(key: "userId");
  }

  Future<void> deleteUserId() async {
    await storage.delete(key: "userId");
  }
}
