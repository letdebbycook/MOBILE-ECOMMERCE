import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shopdebby/homepage.dart';
import 'package:shopdebby/onboardingpage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(const Duration(seconds: 3),() => Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) =>const OnBoardingPage())
    ));
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'lib/image/cart.png',
              scale: 1.2,
            ),
            const SizedBox(height: 16),
            const Text(
              'Shop Debby',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}  