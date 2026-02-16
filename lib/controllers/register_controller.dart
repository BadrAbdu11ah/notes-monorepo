import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/controllers/auth_controller.dart';
import 'package:notes_api/core/class/state_request.dart';

class RegisterController extends GetxController {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final AuthController authController = Get.find();

  StateRequest stateRequest = StateRequest.none;

  @override
  void onInit() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  Future<void> register() async {
    if (nameController.text.isEmpty && emailController.text.isEmpty) {
      Get.snackbar("تنبيه", "يرجى ملء جميع الحقول");
    }
    stateRequest = StateRequest.loading;
    update();

    final response = await authController.api.post('/register', {
      'name': nameController.text,
      'email': emailController.text,
      'password': passwordController.text,
    }, auth: false);

    response.fold(
      // Left
      (failure) {
        stateRequest = failure;
        Get.snackbar('خطأ', 'فشل إنشاء الحساب');
      },
      //Right
      (data) async {
        stateRequest = StateRequest.success;
        await authController.saveAuthData(data['data']);
        Get.offAllNamed('/notes-view');
      },
    );
    update();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
