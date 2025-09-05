import 'package:flutter/material.dart';

class Mybottomnavigation extends StatefulWidget {
  const Mybottomnavigation({super.key});

  @override
  State<Mybottomnavigation> createState() => _MybottomnavigationState();
}

class _MybottomnavigationState extends State<Mybottomnavigation> {
  int selectedIndex = 0;
  List<String> names = [
    "home",
    "search",
    "profile"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        currentIndex: selectedIndex,
        onTap: (int value) {
          selectedIndex = value;
          setState(() {});
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "search"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "setting"),
        ],
      ),
      body: Center(child: Text(names[selectedIndex ])),
    );
  }
}
