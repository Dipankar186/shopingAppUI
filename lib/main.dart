import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'Screens/LoginScreen.dart';
import 'Screens/mainScreen/mainScreen.dart';

void main() {
  runApp(PostApp());
}

class PostApp extends StatelessWidget {
  const PostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Loginscreen(),

      // BottomNavBar()
    );
  }
}
