import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MaterialApp(
      title: 'HMTI Books',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 195, 43, 119), // ✅ Warna pink Anda
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.notoSansTextTheme(textTheme),
      ),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}