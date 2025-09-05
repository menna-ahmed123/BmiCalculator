import 'package:flutter/material.dart';
import 'package:instant_project/models/bmihelber.dart';

class CalcBmi extends StatelessWidget {
  const CalcBmi({super.key, required this.result, required this.onReset});
  final double result;
  final VoidCallback onReset;

  String get myState => BmiHelper.getBmiStatus(result);
  Color get myyColor => BmiHelper.getBmiColor(result);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: AppBar(
        elevation: 8,
        backgroundColor: Color(0xff24263B),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 25, width: double.infinity),
          Text(
            "Your Result",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              color: Color(0xff333244),
              borderRadius: BorderRadius.circular(12),
            ),
            height: 503,
            width: 319,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Text(
                    myState,
                    style: TextStyle(fontSize: 20, color: myyColor),
                  ),
                ),
                Expanded(
                  child: Text(
                    result.toStringAsFixed(2),
                    style: TextStyle(fontSize: 64, color: myyColor),
                  ),
                ),
                Expanded(
                  child: Text(
                    "You have a  $myState Body",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          Container(
            // width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 60),
                backgroundColor: Colors.pink,
              ),
              onPressed: () {
                Navigator.pop(context);
                onReset();
              },
              child: Text(
                "Re_Calculate",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
