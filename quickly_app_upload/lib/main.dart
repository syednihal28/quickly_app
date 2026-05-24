import 'package:flutter/material.dart';
import 'package:quickly_app/SplashScreen.dart';
import 'package:quickly_app/pages/HomePage.dart';
import 'package:quickly_app/pages/mens.dart';
import 'package:quickly_app/pages/profile.dart';
import 'package:quickly_app/pages/womens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen()
    );
    
    }}