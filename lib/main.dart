import 'package:flutter/material.dart';
import 'package:simple_calculator_app/screens/home_screen.dart';

void main() {
  runApp(const CalculatorApp());
}

const PrimaryColor = Color(0xff131629);

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: Scaffold(body: HomeScreen()),
    );
  }
}
