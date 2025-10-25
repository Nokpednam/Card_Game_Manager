import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/card_provider.dart';
import 'screens/card_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CardProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card Game Manager',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1E1E2E), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2B2B3C),
          foregroundColor: Colors.white,
          elevation: 1,
          centerTitle: true,
        ),
        cardColor: const Color(0xFF2B2B3C), 
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFE0E0E0)), // สีฟอนต์หลัก
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2B2B3C),
          labelStyle: const TextStyle(color: Color(0xFFE0E0E0)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF44475A)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF6C63FF)),
          ),
        ),
      ),
      home: const CardListScreen(),
    );
  }
}
