import 'package:flutter/material.dart';
import 'package:session5/Screen1.dart';
import 'package:session5/Screen2.dart';

// import 'package:session5/screen1.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: Screen2());
  }
}
