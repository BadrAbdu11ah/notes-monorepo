// استخدام GetView للوصول للمتحكم الخاص بالصفحة
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_api/controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // شعار التطبيق
            const Icon(
              Icons.note_alt_rounded,
              size: 100,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 20),
            const Text(
              "مفكرتي الذكية",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
