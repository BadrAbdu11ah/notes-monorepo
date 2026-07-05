import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/core/class/handling_data_view.dart';
import '../controllers/edit_note_controller.dart';

class EditNoteView extends GetView<EditNoteController> {
  const EditNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تعديل الملاحظة")),
      body: GetBuilder<EditNoteController>(
        builder: (controller) => HandlingDataView(
          state: controller.stateRequest,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: controller.titleController,
                    decoration: InputDecoration(
                      labelText: "العنوان",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: controller.contentController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: "المحتوى",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  MaterialButton(
                    color: Colors.orangeAccent,
                    textColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    onPressed: () => controller.saveChanges(),
                    child: const Text("تحديث الآن"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
