import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Calculator(),
  ));

}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  // Variables to store values
  String display = "0";
  double first = 0;
  String op = "";

  // This function runs when any button is pressed
  void press(String value) {
    setState(() {
      if (value == "C") {
        // Clear button
        display = "0";
        first = 0;
        op = "";
      } else if (value == "+" || value == "-") {
        // Save first number and operator
        first = double.parse(display);
        op = value;
        display = "0";
      } else if (value == "=") {
        // Calculate answer
        double second = double.parse(display);
        double ans = 0;
        if (op == "+") ans = first + second;
        if (op == "-") ans = first - second;
        display = ans.toString();
        if (display.endsWith(".0")) {
          display = display.replaceAll(".0", "");
        }
      } else {
        // Number button
        if (display == "0") {
          display = value;
        } else {
          display = display + value;
        }
      }
    });
  }

  // This function makes one button
  Widget myButton(String value) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(4),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () => press(value),
            child: Text(value, style: TextStyle(fontSize: 22)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 260,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[400],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Display Box
              Container(
                height: 70,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.all(10),
                color: Colors.black,
                child: Text(display,
                    style: TextStyle(fontSize: 30, color: Colors.white)),
              ),
              SizedBox(height: 10),
              // Buttons Rows
              Row(children: [myButton("7"), myButton("8"), myButton("9"), myButton("+")]),
              Row(children: [myButton("4"), myButton("5"), myButton("6"), myButton("-")]),
              Row(children: [myButton("1"), myButton("2"), myButton("3"), myButton("=")]),
              Row(children: [myButton("C"), myButton("0")]),
            ],
          ),
        ),
      ),
    );
  }
}
