import 'package:flutter/material.dart';

class AppTheme{
  static ThemeData defaultTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      primary: Colors.indigo,
      secondary: Colors.indigo,
      background:Colors.white,
      brightness: Brightness.light,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.indigo,
        foregroundColor:Colors.white, 
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
         color: Colors.black,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: Colors.black,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
           color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        )
      )
      ,elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),

          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color:Colors.indigo,
          )
        ),
        focusedBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color:Colors.indigo,width: 2
          )
        ),
      ),
  );



}