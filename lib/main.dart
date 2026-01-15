import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(FoodieApp());
}

class FoodieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie Express UTS',
      theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: false),
      home: SplashScreen(),
    );
  }
}