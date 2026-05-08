import 'package:flutter/material.dart';
import 'package:untitled/screens/home_page.dart';
import 'package:untitled/screens/login_page.dart'; // تأكد أن المسار هنا صحيح حسب مكان ملف اللوجين عندك

void main() {
  runApp(const TokuApp());
}

class TokuApp extends StatelessWidget {
  const TokuApp({super.key}); // استخدام الطريقة الأحدث للـ Key

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // قمنا بتغيير البداية لتكون صفحة تسجيل الدخول
      home: const LoginPage(),
    );
  }
}