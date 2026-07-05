import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/Bindings/initial_binding.dart';
import 'package:notes_api/app_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    GetMaterialApp(
      initialBinding: InitialBinding(),
      getPages: AppPage.routes,
      initialRoute: '/',
    ),
  );
}
