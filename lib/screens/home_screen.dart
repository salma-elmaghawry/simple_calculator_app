import 'package:flutter/material.dart';
import 'package:simple_calculator_app/main.dart';
import 'package:simple_calculator_app/widgets/custom_number.dart';
import 'package:simple_calculator_app/widgets/operations_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int number1 = 0;
  int number2 = 0;
  int result = 0;
  bool isFabExpanded = false;

  void incrementNumber1() {
    setState(() {
      number1++;
    });
  }

  void decrementNumber1() {
    setState(() {
      number1--;
    });
  }

  void incrementNumber2() {
    setState(() {
      number2++;
    });
  }

  void decrementNumber2() {
    setState(() {
      number2--;
    });
  }

  void performOperation(String operation) {
    setState(() {
      switch (operation) {
        case '+':
          result = number1 + number2;
          break;
        case '-':
          result = number1 - number2;
          break;
        case '×':
          result = number1 * number2;
          break;
        case '÷':
          if (number2 != 0) {
            result = number1 ~/ number2;
          } else {
            result = 0;
          }
          break;
        case '%':
          if (number2 != 0) {
            result = number1 % number2;
          } else {
            result = 0;
          }
          break;
      }
    });
  }

  void resetAll() {
    setState(() {
      number1 = 0;
      number2 = 0;
      result = 0;
      isFabExpanded = false;
    });
  }

  void clearResult() {
    setState(() {
      result = 0;
      isFabExpanded = false;
    });
  }

  void toggleFab() {
    setState(() {
      isFabExpanded = !isFabExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Easy CALC App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.grid_view, color: Colors.white),
        ),
        backgroundColor: PrimaryColor,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              "assets/images/easy_learn_logo.png",
              height: 30,
              width: 30,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Numbers Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomNumber(
                  number: number1,
                  onIncrement: incrementNumber1,
                  onDecrement: decrementNumber1,
                ),
                CustomNumber(
                  number: number2,
                  onIncrement: incrementNumber2,
                  onDecrement: decrementNumber2,
                ),
              ],
            ),
            const SizedBox(height: 30),
            // Operations Section
            Expanded(
              child: OperationsSection(onOperationSelected: performOperation),
            ),
            // Result Container
            SizedBox(
              width: 250, // Adjust this value to change width
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 30,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Result: $result',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Expandable buttons
          if (isFabExpanded) ...[
            FloatingActionButton(
              heroTag: 'undo',
              onPressed: resetAll,
              backgroundColor: PrimaryColor,
              mini: false,
              child: const Icon(Icons.undo, color: Colors.white),
            ),
            const SizedBox(height: 30),
          ],
          
          // Main FAB
          FloatingActionButton(
            heroTag: 'main',
            onPressed: toggleFab,
            backgroundColor: PrimaryColor,
            child: Icon(
              isFabExpanded ? Icons.close : Icons.add,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
