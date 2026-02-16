import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:notes_api/services/api_service.dart';

class AuthController extends GetxController {
  // ربط طبقة البيانات بالمتحكم
  final ApiService api = Get.find();
  final storage = const FlutterSecureStorage();

  Map user = {};

  // حفظ التوكن والبيانات
  Future<void> saveAuthData(Map data) async {
    await storage.write(key: 'token', value: data['token']);
    user = data['user'];
    update();
  }

  // حذف التوكن والبيانات
  Future<void> deleteAuthData() async {
    await storage.delete(key: 'token');
    user = {};
    update();
  }
}
