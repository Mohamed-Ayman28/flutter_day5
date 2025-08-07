import 'package:flutter/material.dart';
import 'package:flutter_day5/basketball.dart';
import 'package:flutter_day5/business_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(), 
      home: const BusinessCard()
      home: const BasketballScreen(),
      );
  }
}
