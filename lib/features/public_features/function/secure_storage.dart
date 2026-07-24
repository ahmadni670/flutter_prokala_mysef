import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  Future<String?> getUserToken() async {
    final Token= await FlutterSecureStorage().read(key: 'token');
    return Token;
  }
  Future<void> saveUserToken(token)async {
    await FlutterSecureStorage().write(key: 'token', value:token);
  }
  Future<void>deleteUserToken()async {
    await FlutterSecureStorage().delete(key: 'token');
  }
}
