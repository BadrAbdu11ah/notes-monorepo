import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/core/class/handling_data_view.dart';
import '../controllers/add_note_controller.dart';

class AddNoteView extends GetView<AddNoteController> {
  const AddNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة ملاحظة جديدة")),
      body: GetBuilder<AddNoteController>(
        builder: (controller) => HandlingDataView(
          state: controller.stateRequest,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // حقل إدخال العنوان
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
                // حقل إدخال المحتوى
                TextField(
                  controller: controller.contentController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: "تفاصيل الملاحظة",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                // زر لإضافة الملاحظة
                MaterialButton(
                  color: Colors.blueAccent,
                  textColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onPressed: () {
                    controller.addNote();
                  },
                  child: const Text(
                    "إضافة الملاحظة",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
