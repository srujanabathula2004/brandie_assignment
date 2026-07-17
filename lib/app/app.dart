import 'package:flutter/material.dart';
import '../screens/smart_post/smart_post_screen.dart';
import 'app_theme.dart';

class BrandieApp extends StatelessWidget {
  const BrandieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Brandie Assignment",
      theme: AppTheme.lightTheme,
      home: const SmartPostScreen(),
    );
  }
}
