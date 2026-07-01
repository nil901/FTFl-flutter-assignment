import 'package:flutter/material.dart';

class roseIcon extends StatelessWidget {
  const roseIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return        Align(
  alignment: Alignment.bottomRight,
  child: Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      color: const Color(0xFFFFF8F8),
      shape: BoxShape.circle,
      border: Border.all(
        color: const Color(0xFFF2D5DD),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Center(
      child: Image.asset(
        "assets/Icons/rose.png",
        width: 20,
        height: 20,
        fit: BoxFit.contain,
      ),
    ),
  ),
);
  }
}