import 'package:flutter/material.dart';
import 'screens/language_selection_screen.dart';

void main() {
  runApp(const DigiRakshakApp());
}

class DigiRakshakApp extends StatelessWidget {
  const DigiRakshakApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DigiRakshak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        primaryColor: const Color(0xFF0891B2),
        scaffoldBackgroundColor: const Color(0xFFFEFCF7),
        cardColor: Colors.white,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const LanguageSelectionScreen(),
    );
  }
}

