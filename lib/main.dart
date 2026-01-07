import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const MushroomGuardApp());
}

class MushroomGuardApp extends StatelessWidget {
  const MushroomGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mushroom Guard',
      theme: AppTheme.light(),
      home: const HomePage(),
    );
  }
}