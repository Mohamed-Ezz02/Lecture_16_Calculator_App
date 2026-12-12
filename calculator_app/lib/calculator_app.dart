import 'package:flutter/material.dart';
import 'package:calculator_app/home_screen.dart';

class Calculator_App_UI extends StatelessWidget {
  const Calculator_App_UI({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(), // تم التصحيح من Calculator_App_UI إلى HomeScreen
    );
  }
}