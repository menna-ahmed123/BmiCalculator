import 'package:flutter/material.dart';

class CalculateScreen extends StatefulWidget {
  CalculateScreen({super.key});

  @override
  State<CalculateScreen> createState() => _CalculateScreenState();
}

class _CalculateScreenState extends State<CalculateScreen> {
  double num1 = 0;
  double num2 = 0;
  double result = 0;
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  TextEditingController myController = TextEditingController();

  // ================= العمليات =================

  double add(double a, double b) {
    result = a + b;
    return result;
  }

  double subtract(double a, double b) {
    result = a - b;
    return result;
  }

  double multiply(double a, double b) {
    result = a * b;
    return result;
  }

  double divide(double a, double b) {
    if (b == 0) {
      result = 0;
    } else {
      result = a / b;
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xff007B6A)),
      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: Container(
              height: 200,
              width: double.infinity,
              color: Color(0xff007B6A),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextFormField(
                      //obscureText: true
                      controller: num1Controller,

                      decoration: InputDecoration(
                        hintText: "Num1",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(width: 2, color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(width: 2, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 16, right: 16),
                    child: TextFormField(
                      controller: num2Controller,

                      //obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Num2",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(width: 2, color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(width: 2, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(width: 20, height: 10, color: Color(0xff04493D)),
              Text("Result = $result"),
              Container(width: 20, height: 10, color: Color(0xff04493D)),
            ],
          ),
          SizedBox(height:60),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              child: Container(
                width: double.infinity,
                color: Color(0xff007B6A),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FloatingActionButton(
                      onPressed: () {
                         num1 = double.tryParse(num1Controller.text) ?? 0;
                        num2 = double.tryParse(num2Controller.text) ?? 0;
                        add(num1, num2);
                        setState(() {});
                      },
                      child: Icon(Icons.add, size: 20),
                    ),
                    FloatingActionButton(
                      onPressed: () {
                        num1 = double.tryParse(num1Controller.text) ?? 0;
                        num2 = double.tryParse(num2Controller.text) ?? 0;
                        subtract(num1, num2);
                        setState(() {
                          
                        });
                      },
                      child: Icon(Icons.remove, size: 20),
                    ),
                    FloatingActionButton(
                      onPressed: () {
                         num1 = double.tryParse(num1Controller.text) ?? 0;
                        num2 = double.tryParse(num2Controller.text) ?? 0;
                        multiply(num1, num2);
                        setState(() {});
                      },
                      child: Icon(Icons.close, size: 20),
                    ),
                    FloatingActionButton(
                      onPressed: () {
                         num1 = double.tryParse(num1Controller.text) ?? 0;
                        num2 = double.tryParse(num2Controller.text) ?? 0;
                        divide(num1, num2);
                        setState(() {});
                      },
                      child: Text("÷", style: TextStyle(fontSize: 20)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
