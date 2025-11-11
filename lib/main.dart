import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; 

void main() {
  runApp(const InstagramApp());
}

class InstagramApp extends StatelessWidget {
  const InstagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone',
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      home: HomeScreen(), // <-- Hapus 'const' dulu
      debugShowCheckedModeBanner: false,
    );
  }
}

// https://chat.qwen.ai/s/2e8eb995-2d26-4049-aacd-cbe073fec4f8?fev=0.0.242