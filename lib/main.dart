import 'package:flutter/material.dart';
import 'presentation/screens/post_list_screen.dart';
import 'core/constants/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Modular Demo',
      debugShowCheckedModeBanner: false, // ✅ Removes the debug banner
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const PostListScreen(),
    );
  }
}
