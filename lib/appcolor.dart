import 'package:flutter/material.dart';
class AppColors {
  // Gradient for light mode
  static LinearGradient lightGradient = LinearGradient(
  

    colors: [
              Colors.indigo.shade50,
              Colors.orange.shade50,
              Colors.yellow.shade50,
            ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradient for dark mode
  static LinearGradient darkGradient = LinearGradient(
    colors: [Colors.grey.shade900, Colors.black],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Example: simple solid colors too
 // static Color lightBackground = Colors.white;
  //static Color darkBackground = Colors.grey.shade900;
}