import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:todo_app_api_bloc/screens/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.microtask(() {
      Future.delayed(const Duration(seconds: 3), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      });
    });
    return Scaffold(
      body: Center(child: Lottie.asset('assets/Task_Loader.json')),
    );
  }
}
