import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/controllers/auth_controller.dart';
import 'package:notes_api/core/class/state_request.dart';

class LoginController extends GetxController {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final AuthController authController = Get.find();

  StateRequest stateRequest = StateRequest.none;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  Future<void> login() async {
    stateRequest = StateRequest.loading;
    update();

    var response = await authController.api.post('/login', {
      'email': emailController.text,
      'password': passwordController.text,
    }, auth: false);

    response.fold(
      (failure) {
        stateRequest = StateRequest.none;
        Get.snackbar(
          'تنبيه',
          'تأكد من البيانات',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (data) async {
        // في حالة النجاح (الجهة اليمنى Right)
        stateRequest = StateRequest.success;

        // حفظ البيانات في المتحكم العام وتخزين التوكن
        await authController.saveAuthData(data['data']);

        Get.offAllNamed('/notes-view');
      },
    );
    update();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
