import 'package:flutter/material.dart';

class CustomNumber extends StatelessWidget {
  final int number;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CustomNumber({
    super.key,
    required this.number,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$number',
          style: const TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.w300,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 5),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIcon(
              color: const Color(0xFF4CAF50),
              icon: Icons.add,
              onTap: onIncrement,
            ),
            const SizedBox(height: 5),
            CustomIcon(
              color: const Color(0xFFE53935),
              icon: Icons.remove,
              onTap: onDecrement,
            ),
          ],
        ),
      ],
    );
  }
}

class CustomIcon extends StatelessWidget {
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const CustomIcon({
    super.key,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Center(child: Icon(icon, color: Colors.white, size: 18)),
      ),
    );
  }
}
