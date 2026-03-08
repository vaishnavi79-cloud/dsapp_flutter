import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'theme.dart';

void main() {
  runApp(const DSApp());
}

class DSApp extends StatelessWidget {
  const DSApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Canteen Demand Predictor',
      theme: buildTheme(),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
