import 'package:get/get.dart';
import 'package:notes_api/controllers/view_note_controller.dart';

class ViewNotesBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ViewNoteController());
  }
}
