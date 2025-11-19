import 'package:flutter/material.dart';
import 'screens/splash_screen.dart'; // Import SplashScreen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini', 
      theme: ThemeData(
        // Ganti primarySwatch ke penggunaan ColorScheme langsung
        // primary: Warna dasar yang lebih modern
        primaryColor: const Color(0xFF6A1B9A), // Deep Purple yang sedikit gelap
        useMaterial3: true,
        fontFamily: 'Roboto', // Contoh: Terapkan font yang lebih umum
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white, // App bar putih
          foregroundColor: Color(0xFF6A1B9A), // Warna ikon/teks di App bar
          elevation: 0, // Hilangkan bayangan
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A1B9A), // Warna ungu
          brightness: Brightness.light,
        ).copyWith(
          secondary: const Color(0xFFFFC107), // Warna aksen (kuning/emas)
        ),
      ),
      home: const SplashScreen(), 
      debugShowCheckedModeBanner: false, 
    );
  }
}