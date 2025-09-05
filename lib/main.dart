import 'package:flutter/material.dart';
import 'package:instant_project/screens/calculator_screen.dart';
import 'package:instant_project/widgets/bottom_navigation.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreenState()
    );
  }
}
