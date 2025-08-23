import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_essentials/core/router/app_router.dart';
import 'package:student_essentials/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: StudentEssentialsApp()));
}

class StudentEssentialsApp extends StatelessWidget {
  const StudentEssentialsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Student Essentials',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Default to dark theme
      routerConfig: appRouter,
    );
  }
}
