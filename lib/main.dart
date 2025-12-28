import 'package:flutter/material.dart';
import 'package:starbuck/index.dart';

void main() {
  // Entry point of the application
  runApp(Starbucks());
}

class Starbucks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Index());
  }
}
