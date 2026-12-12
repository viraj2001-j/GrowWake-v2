
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const GrawwakeApp());
}

class GrawwakeApp extends StatelessWidget {
  const GrawwakeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grawwake',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
