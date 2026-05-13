import 'package:flutter/material.dart';
import 'package:project/screens/homescreen.dart';

void main() {
  runApp(const GPAApp());
}

class GPAApp extends StatelessWidget {
  const GPAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPA App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Homescreen(),
    );
  }
}
