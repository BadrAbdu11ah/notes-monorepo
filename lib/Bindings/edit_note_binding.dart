import 'package:get/get.dart';
import 'package:notes_api/controllers/edit_note_controller.dart';

class EditNoteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditNoteController());
  }
}
