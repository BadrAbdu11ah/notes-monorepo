import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/controllers/auth_controller.dart';
import 'package:notes_api/core/class/state_request.dart';
import 'package:notes_api/model/note_model.dart';

class EditNoteController extends GetxController {
  AuthController authController = Get.find();

  late TextEditingController titleController;
  late TextEditingController contentController;
  late NoteModel noteData;

  StateRequest stateRequest = StateRequest.none;

  @override
  void onInit() {
    noteData = Get.arguments;

    titleController = TextEditingController(text: noteData.title);
    contentController = TextEditingController(text: noteData.content);
    super.onInit();
  }

  Future<void> saveChanges() async {
    stateRequest = StateRequest.loading;
    update();

    // 2. إرسال طلب التحديث (بوت) للسيرفر
    final response = await authController.api.put('/notes/${noteData.id}', {
      'title': titleController.text,
      'content': contentController.text,
    });

    response.fold(
      (failure) {
        stateRequest = StateRequest.none;
        Get.snackbar(
          "تنبيه",
          "فشل التحديث",
          snackPosition: SnackPosition.BOTTOM,
        );
      },
      (data) {
        stateRequest = StateRequest.success;
        Get.snackbar(
          "تنبيه",
          "تم التحديث",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAllNamed("/notes-view");
      },
    );
    update();
  }

  @override
  void onClose() {
    titleController.dispose();
    contentController.dispose();
    super.onClose();
  }
}
