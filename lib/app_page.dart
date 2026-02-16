import 'package:get/get.dart';
import 'package:notes_api/Bindings/add_note_binding.dart';
import 'package:notes_api/Bindings/edit_note_binding.dart';
import 'package:notes_api/Bindings/view_notes_binding.dart';
import 'package:notes_api/Bindings/login_binding.dart';
import 'package:notes_api/Bindings/register_binding.dart';
import 'package:notes_api/Bindings/splash_binding.dart';
import 'package:notes_api/view/add_note_view.dart';
import 'package:notes_api/view/edit_note_view.dart';
import 'package:notes_api/view/login_view.dart';
import 'package:notes_api/view/view_notes.dart';
import 'package:notes_api/view/register_view.dart';
import 'package:notes_api/view/splash_view.dart';

class AppPage {
  static final List<GetPage> routes = [
    GetPage(
      name: '/',
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: '/login',
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: '/register',
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: '/notes-view',
      page: () => const ViewNotes(),
      binding: ViewNotesBinding(),
    ),
    GetPage(
      name: '/edit-note',
      page: () => const EditNoteView(),
      binding: EditNoteBinding(),
    ),
    GetPage(
      name: '/add-note',
      page: () => const AddNoteView(),
      binding: AddNoteBinding(),
    ),
  ];
}
