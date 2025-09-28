import 'package:flutter/material.dart';
import "package:third_project/expenses.dart";
void main() {
  runApp
  (
    MaterialApp
    (
      theme: ThemeData(),
      darkTheme: ThemeData.dark(),
      home: Expenses()
    )
  );
}

