import 'package:flutter/material.dart';
import 'package:ieee_5day/ExploreEgypt.dart';
// ignore: unused_import
import 'package:ieee_5day/WhatsApp.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ExploreEgypt());
  }
}
