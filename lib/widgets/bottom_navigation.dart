import 'package:flutter/material.dart';
import 'package:instant_project/screens/calculator_screen.dart';
import 'package:instant_project/screens/home_screen.dart';
import 'package:instant_project/screens/login_screen.dart';

class LoginScreenState extends StatefulWidget {
  const LoginScreenState({super.key});

  @override
  State<LoginScreenState> createState() => _LoginScreenStateState();
}

class _LoginScreenStateState extends State<LoginScreenState> {
  int index = 0;
  List<Widget> myWidget = [
   LoginScreen(), BmiScreen(),CalculateScreen()

    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Color(0xff4277FD),
      //appBar: AppBar(backgroundColor: Color(0xff4277FD)),

      body: myWidget[index],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromARGB(255, 1, 1, 1),
        unselectedItemColor: Colors.grey,
        currentIndex: index,
        onTap: (value) {
          index = value;
          setState(() {
            
          });
        },
        items: [
          BottomNavigationBarItem(icon:Icon(Icons.login), label: "Login"),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_weight),
            label: "bmi",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Calculator",
          ),
        ],
      ),
    );
  }
}
