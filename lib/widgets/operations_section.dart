import 'package:flutter/material.dart';
import 'package:simple_calculator_app/widgets/custom_oper_container.dart';

class OperationsSection extends StatelessWidget {
  final Function(String) onOperationSelected;

  const OperationsSection({super.key, required this.onOperationSelected});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomOperContainer(
            operationTitle: "Addition",
            operationSymbol: "+",
            onTap: () => onOperationSelected('+'),
          ),
          const SizedBox(height: 15),
          CustomOperContainer(
            operationTitle: "Subtraction",
            operationSymbol: "-",
            onTap: () => onOperationSelected('-'),
          ),
          const SizedBox(height: 15),
          CustomOperContainer(
            operationTitle: "Multiplication",
            operationSymbol: "×",
            onTap: () => onOperationSelected('×'),
          ),
          const SizedBox(height: 15),
          CustomOperContainer(
            operationTitle: "Division",
            operationSymbol: "÷",
            onTap: () => onOperationSelected('÷'),
          ),
          const SizedBox(height: 15),
          CustomOperContainer(
            operationTitle: "Modulus",
            operationSymbol: "%",
            onTap: () => onOperationSelected('%'),
          ),
        ],
      ),
    );
  }
}
