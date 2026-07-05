import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final storage = const FlutterSecureStorage();

  @override
  void onReady() {
    print("================= start onReady SplashController");
    checkToken();
    super.onReady();
  }

  void checkToken() async {
    await Future.delayed(const Duration(seconds: 2));

    print("--- بدأت دالة checkToken ---");
    try {
      final token = await storage.read(key: 'token');
      print("--- التوكن المستلم: $token ---");
      if (token != null) {
        Get.offAllNamed('/notes-view');
        return;
      }
      Get.offAllNamed('/login');
    } catch (e) {
      print("--- خطأ في قراءة التوكن: $e ---");
      Get.offAllNamed('/login'); // التوجه للوجن في حال حدوث خطأ
    }
  }
}
