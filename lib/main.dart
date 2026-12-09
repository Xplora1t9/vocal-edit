import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const VocalEditApp());
}

class VocalEditApp extends StatelessWidget {
  const VocalEditApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vocal Edit',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey.shade900),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}
