import 'dart:math';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.height,
    required this.weight,
    required this.age,
    this.gender,
  });

  final int height;
  final int weight;
  final int age;
  final Gender? gender;

  static const Color darkAppBar = Color(0xFF24263B);
  static const Color resultCardColor = Color(0xFF333244);
  static const Color accentPink = Color(0xFFE83D67);
  static const Color normalGreen = Color(0xFF22E584);
  static const Color mutedText = Color(0xFF8B8C9E);

  double _calculateBmi() {
    final meters = height / 100.0;
    return weight / pow(meters, 2);
  }

  String _statusText(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25.0) return 'Normal';
    if (bmi < 30.0) return 'Overweight';
    return 'Obese';
  }

  Color _statusColor(double bmi) {
    if (bmi < 18.5) return Colors.amber;
    if (bmi < 25.0) return normalGreen;
    if (bmi < 30.0) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  String _interpretationText(double bmi) {
    if (bmi < 18.5) {
      return 'You Have a Lower Than Normal Body Weight, Try to Eat More.';
    }
    if (bmi < 25.0) {
      return 'You Have a Normal Body Weight,\nGood Job.';
    }
    if (bmi < 30.0) {
      return 'You Have a Higher Than Normal Body Weight, Try to Exercise More.';
    }
    return 'You Have a High Body Weight, Consult a Specialist for Guidance.';
  }

  @override
  Widget build(BuildContext context) {
    final bmi = _calculateBmi();
    final bmiFormatted = bmi.toStringAsFixed(1);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: darkAppBar,
        elevation: 4,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, 12),
            child: Text(
              'Your Result',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [Shadow(color: Color(0x26000000), blurRadius: 4, offset: Offset(0, 2))],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: resultCardColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      _statusText(bmi),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: _statusColor(bmi),
                      ),
                    ),
                    Text(
                      bmiFormatted,
                      style: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      _interpretationText(bmi),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.4,
                        color: mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 75,
              color: accentPink,
              alignment: Alignment.center,
              child: const Text('Re - Calculate',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}