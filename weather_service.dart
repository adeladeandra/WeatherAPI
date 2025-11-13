import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weather_model.dart'; // Pastikan path ini benar dan WeatherModel sudah lengkap

class WeatherService {
  // PENTING: API Key ini bersifat sensitif dan sebaiknya disimpan dengan aman
  final String apiKey = 'c5c99d859593cf73569b856e5bc1ee13'; 

  // Mengambil data cuaca saat ini untuk kota yang ditentukan
  Future<WeatherModel> fetchWeather(String city) async {
    // Parameter 'units=metric' memastikan suhu dalam Celsius.
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      // Data berhasil diambil
      final Map<String, dynamic> data = json.decode(response.body);
      
      // Mengubah JSON (Map) menjadi objek WeatherModel
      // Catatan: Pastikan WeatherModel Anda mengonversi Kecepatan Angin dari m/s ke km/h (3.6 * m/s) 
      // untuk mencocokkan format "15 km/h" pada gambar.
      return WeatherModel.fromJson(data);
      
    } else {
      // Penanganan Error Spesifik: Kota tidak ditemukan (Status Code 404)
      if (response.statusCode == 404) {
          throw Exception('Kota tidak ditemukan: Mohon cek nama kota yang dimasukkan.');
      }
      // Penanganan Error Umum
      throw Exception('Gagal memuat data cuaca untuk $city. Status Code: ${response.statusCode}');
    }
  }
}