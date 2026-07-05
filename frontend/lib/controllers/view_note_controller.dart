import 'package:get/get.dart';
import 'package:notes_api/controllers/auth_controller.dart';
import 'package:notes_api/core/class/state_request.dart';
import 'package:notes_api/core/function/handing_data_controller.dart';
import 'package:notes_api/model/note_model.dart';

class ViewNoteController extends GetxController {
  AuthController authController = Get.find();

  StateRequest stateRequest = StateRequest.none;
  List<NoteModel> notesList = [];

  bool isOnPress = false;

  // دالة لجلب الملاحظات عند سحب الصفحة للأسفل (Refresh)
  Future<void> refreshNotes() async {
    stateRequest = StateRequest.loading;
    await getNotes();
    stateRequest = StateRequest.none;
  }

  // جلب جميع الملاحظات
  Future<void> getNotes() async {
    notesList.clear();
    stateRequest = StateRequest.loading;
    update();

    final response = await authController.api.get('/notes');

    response.fold(
      (failure) {
        stateRequest = failure;
      },
      (data) {
        stateRequest = StateRequest.success;
        List responseData = data['data'];
        notesList.addAll(responseData.map((e) => NoteModel.fromJson(e)));

        if (notesList.isEmpty) stateRequest = StateRequest.noData;
      },
    );
    update();
  }

  // حذف ملاحظة
  Future<void> deleteNote(int id) async {
    if (isOnPress) return;
    isOnPress = true;
    var response = await authController.api.delete('/notes/$id');

    if (!response) {
      Get.snackbar("تنبيه", "فشل الحذف");
      stateRequest = StateRequest.none;
      update();
      return;
    }
    int index = notesList.indexWhere((element) => element.id == id);
    if (index != -1) notesList.removeWhere((element) => element.id == id);
    if (notesList.isEmpty) stateRequest = StateRequest.noData;
    isOnPress = false;
    update();
  }

  // دالة تسجيل الخروج بأسلوبك المفضل
  Future<void> logout() async {
    stateRequest = StateRequest.loading;
    update();
    final response = await authController.api.post('/logout', {});
    stateRequest = handlingData(response);

    if (stateRequest == StateRequest.failure ||
        stateRequest == StateRequest.success) {
      stateRequest = StateRequest.success;
      await authController.deleteAuthData();
      Get.offAllNamed('/login');
    } else {
      Get.snackbar('خطأ', 'فشل تسجيل الخروج');
      stateRequest = StateRequest.none;
    }
    update();
  }

  void goToAddNote() {
    Get.toNamed('/add-note');
  }

  void goToEditNote(NoteModel note) {
    Get.toNamed('/edit-note', arguments: note);
  }

  @override
  void onInit() {
    getNotes();
    super.onInit();
  }
}
