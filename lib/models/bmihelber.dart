import 'package:flutter/material.dart';

 class BmiHelper {
  static String getBmiStatus(double result) {
    if (result < 18.5) {
      return "Underweight";
    } else if (result >= 18.5 && result < 24.9) {
      return "Normal Weight";
    } else if (result >= 25 && result < 29.9) {
      return "Overweight";
    } else if (result >= 30 && result < 34.9) {
      return "Obesity";
    } else {
      return "Extreme Obesity";
    }
  }

  static Color getBmiColor(double result) {
    if (result < 18.5) {
      return Colors.blue;
    } else if (result >= 18.5 && result < 24.9) {
      return Colors.green;
    } else if (result >= 25 && result < 29.9) {
      return Colors.orange;
    } else if (result >= 30 && result < 34.9) {
      return Colors.deepOrange;
    } else {
      return Colors.red;
    }
  }
}
