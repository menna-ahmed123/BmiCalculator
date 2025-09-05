import 'package:flutter/material.dart';
import 'package:instant_project/widgets/calculator_widget.dart';
import 'package:instant_project/widgets/bmi_widget.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  double height = 170;
  double weight = 60;
  int age = 20;

  double calculateBmi(double heightCm, double weightKg) {
    double heightM = heightCm / 100;
    double bmi = weightKg / (heightM * heightM);
    return bmi;
  }

  void onReset() {
    setState(() {
      height = 100.0;
      weight = 0;
      age = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1C2135),
      appBar: AppBar(
        elevation: 8,
        backgroundColor: const Color(0xff24263B),
        title: const Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            MyGender(),
            MySlider(
              height: height,
              onChanged: (newValue) {
                setState(() {
                  height = newValue;
                });
              },
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 21),
              child: Row(
                children: [
                  MyBmi(
                    x: 'Weight',
                    value: weight,
                    onChange: (newvalue) {
                      setState(() {
                        weight = newvalue;
                      });
                    },
                  ),
                  const SizedBox(width: 37),
                  MyBmi(
                    x: "Age",
                    value: age.toDouble(),
                    onChange: (newvalue) {
                      setState(() {
                        age = newvalue.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),
            Calc(
              onPressed: () {
                double result = calculateBmi(height, weight);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return CalcBmi(result: result, onReset: onReset);
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
     
    );
  }
}
