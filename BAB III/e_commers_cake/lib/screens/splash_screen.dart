import 'package:flutter/material.dart';
import 'cake_home_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Setelah 4 detik, pindah ke halaman home
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CakeHomePage()),
      );
    });

    return Scaffold(
      backgroundColor: Colors.pinkAccent,
      body: Center(
        child: Text(
          'Sweet Cake Store',
          style: TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}