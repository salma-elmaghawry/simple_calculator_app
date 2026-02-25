import 'package:flutter/material.dart';
import 'package:simple_calculator_app/main.dart';

class CustomOperContainer extends StatelessWidget {
  final String operationTitle;
  final String operationSymbol;
  final VoidCallback onTap;

  const CustomOperContainer({
    super.key,
    required this.operationTitle,
    required this.operationSymbol,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        width: 220,
        decoration: BoxDecoration(
          color: PrimaryColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            '$operationTitle ($operationSymbol)',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
