// File: weather_model.dart

class WeatherModel {
  final String cityName; // Ditambahkan: Denpasar
  final double temperature; // Suhu: 22°
  final String description; // Deskripsi: CLEAR
  final String iconCode; // Kode untuk ikon cuaca

  final int humidity; // Ditambahkan: 70%
  final double windSpeed; // Ditambahkan: 15 km/h
  final int pressure; // Ditambahkan: 1013 hPa

  // 1. Konstruktor Diperluas
  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
  });

  // 2. Factory Method untuk membuat model dari JSON Map
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // OpenWeatherMap memberikan kecepatan angin dalam m/s. 
    // Kita anggap kode klien (WeatherService) akan mengkonversinya 
    // (misalnya ke km/jam) atau kita lakukan konversi di sini (3.6 * m/s = km/h).
    double windMs = json['wind']['speed'].toDouble();
    double windKmh = windMs * 3.6;

    return WeatherModel(
      // Nama Kota (misalnya, Denpasar)
      cityName: json['name'] as String,
      
      // Data Utama
      temperature: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'] as String,
      iconCode: json['weather'][0]['icon'] as String,

      // Data Detail (di bagian bawah gambar)
      humidity: json['main']['humidity'] as int,
      pressure: json['main']['pressure'] as int,
      windSpeed: windKmh, // Menggunakan nilai yang sudah dikonversi
    );
  }
}