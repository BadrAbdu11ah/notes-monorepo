// ربط طبقة البيانات بالمتحكم بشكل دائم
import 'package:get/get.dart';
import 'package:notes_api/controllers/auth_controller.dart';
import 'package:notes_api/services/api_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiService(baseUrl: "http://192.168.1.7:8000/api"));
    Get.put(AuthController());
  }
}
