import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/core/class/state_request.dart';
import '../services/api_service.dart';

// ربط طبقة البيانات بالمتحكم
class AddNoteController extends GetxController {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final ApiService api = Get.find();

  List notes = [];
  StateRequest stateRequest = StateRequest.none;

  // 2. إضافة ملاحظة جديدة
  Future<void> addNote() async {
    stateRequest = StateRequest.loading;
    update();

    final response = await api.post('/notes', {
      'title': titleController.text,
      'content': contentController.text.isEmpty ? null : contentController.text,
    });
    response.fold(
      (failure) {
        stateRequest = StateRequest.none;
        Get.snackbar(
          "تنبيه",
          "فشلت الإضافة",
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (data) {
        stateRequest = StateRequest.success;
        Get.snackbar(
          "تنبيه",
          "تمت الإضافة",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAllNamed("/notes-view");
      },
    );
    update();
  }
}
