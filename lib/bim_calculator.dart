import 'package:bmi_calculator/home_screen.dart';
import 'package:flutter/material.dart';

class BimCalculator extends StatelessWidget {
  const BimCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(scaffoldBackgroundColor: Color(0xff1C2135)),
      home: HomeScreen(),
    );
  }
}
