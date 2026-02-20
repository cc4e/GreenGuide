import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const GreenGuideApp());
}

class GreenGuideApp extends StatelessWidget {
  const GreenGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Green Guide',
      theme: ThemeData(
        primaryColor: const Color(0xFF9BE15D),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF9BE15D),
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
