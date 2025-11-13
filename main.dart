import 'package:flutter/material.dart';
import 'weather_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Cuaca',
      // Mengubah tema agar lebih sesuai dengan nuansa biru cerah di gambar
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Font yang bersih
        fontFamily: 'Inter', 
      ),
      debugShowCheckedModeBanner: false,
      // Langsung menuju layar cuaca utama
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold di sini hanya berfungsi sebagai wadah, 
    // karena WeatherDisplayWidget akan mengisi layar penuh dengan warna biru.
    // Kami menggunakan 'Denpasar' agar mirip dengan contoh gambar.
    return const WeatherDisplayWidget(city: 'Denpasar');
  }
}