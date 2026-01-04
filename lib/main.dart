import 'package:flutter/material.dart';
import 'package:sign_in_with_google/Screens/home/home_screen.dart';

void main(List<String> args) {
  runApp(MyApp as Widget);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}