import 'package:flutter/material.dart';

// Assuming these are your other screens and widgets
// The full application can be built by combining all these widgets
// You would need to make sure the imports match your file structure
// import 'package:instant_project/widgets/homescreen.dart';
// import 'package:instant_project/widgets/calculatorscreen.dart';

// MyGender widget to select gender
class MyGender extends StatefulWidget {
  const MyGender({super.key});

  @override
  State<MyGender> createState() => _MyGenderState();
}

class _MyGenderState extends State<MyGender> {
  int _selectedIndex = -1; // -1 for no selection, 0 for Male, 1 for Female

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Male container
        InkWell(
          onTap: () {
            setState(() {
              _selectedIndex = 0;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(20),
            width: 155,
            height: 180,
            decoration: BoxDecoration(
              // Change color based on selection
              color: _selectedIndex == 0
                  ? Colors.blue
                  : const Color(0xff24263B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.male, size: 96, color: Colors.white),
                Text(
                  "Male",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        // Female container
        InkWell(
          onTap: () {
            setState(() {
              _selectedIndex = 1;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(20),
            width: 155,
            height: 180,
            decoration: BoxDecoration(
              // Change color based on selection
              color: _selectedIndex == 1
                  ? Colors.pink
                  : const Color(0xFF333244),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Corrected icon for female
                Icon(Icons.female, size: 96, color: Colors.white),
                Text(
                  "Female",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// MySlider widget for height selection
class MySlider extends StatelessWidget {
  final double height;
  final Function(double) onChanged;

  const MySlider({super.key, required this.height, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      width: 350,
      height: 189,
      decoration: BoxDecoration(
        color: const Color(0xff333244),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Height",
            style: TextStyle(color: Color(0xff8B8C9E), fontSize: 20),
          ),
          Text(
            height.toStringAsFixed(2),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.pink,
              inactiveTrackColor: const Color(0xff8B8C9E),
              thumbColor: Colors.pink,
              overlayColor: Colors.pink.withOpacity(0.2),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 15.0),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 25.0),
            ),
            child: Slider(
              value: height,
              onChanged: onChanged,
              min: 100,
              max: 220,
            ),
          ),
        ],
      ),
    );
  }
}


class MyBmi extends StatelessWidget {
  final String x;
  final double value;
  final Function(double) onChange;

  const MyBmi({
    super.key,
    required this.x,
    required this.value,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF24263B),
        borderRadius: BorderRadius.circular(12),
      ),
      height: 180,
      width: 155,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            x,
            style: const TextStyle(fontSize: 20, color: Color(0xff8B8C9E)),
          ),
          const SizedBox(height: 5),
          Text(
            "${value.toInt()}",
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: null,
                mini: true,
                backgroundColor: const Color(0xff8B8C9E),
                child: const Icon(Icons.remove, color: Colors.white),
                onPressed: () {
                  onChange(value - 1);
                },
              ),
              const SizedBox(width: 40),
              FloatingActionButton(
                heroTag: null,
                mini: true,
                backgroundColor: const Color(0xff8B8C9E),
                child: const Icon(Icons.add, color: Colors.white),
                onPressed: () {
                  onChange(value + 1);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Calc widget for the Calculate button
class Calc extends StatelessWidget {
  final VoidCallback onPressed;
  const Calc({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      
   
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.pink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
         
        ),
        onPressed: onPressed,
        child: const Text(
          "Calculate",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
