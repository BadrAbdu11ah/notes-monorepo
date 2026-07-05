// استخدام GetView للوصول للمتحكم الخاص بالصفحة
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/controllers/view_note_controller.dart';
import 'package:notes_api/core/class/handling_data_view.dart';
import 'package:notes_api/model/note_model.dart';

class ViewNotes extends GetView<ViewNoteController> {
  const ViewNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("مفكرتي الذكية"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => controller.logout(),
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.goToAddNote(),
        child: const Icon(Icons.add),
      ),
      body: GetBuilder<ViewNoteController>(
        builder: (controller) => HandlingDataView(
          state: controller.stateRequest,
          child: RefreshIndicator(
            onRefresh: () => controller.refreshNotes(),
            child: ListView.builder(
              itemCount: controller.notesList.length,
              itemBuilder: (context, index) {
                NoteModel note = controller.notesList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    title: Text(
                      "${note.title}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("${note.content}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => controller.goToEditNote(note),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                          ),
                          onPressed: () => controller.deleteNote(note.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
