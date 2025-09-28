import 'package:flutter/material.dart';
import 'screens/login_page.dart';

void main() {
  runApp(const IdeasApp());
}

class IdeasApp extends StatelessWidget {
  const IdeasApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مدونة أفكاري',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16),
        ),
      ),
      home: LoginPage(), // ← يبدأ من شاشة تسجيل الدخول
    );
  }
}
