import 'package:flutter/material.dart';
// import 'weather_model.dart'; // Diperlukan untuk model data cuaca Anda
// import 'weather_service.dart'; // Diperlukan untuk layanan API cuaca Anda

class WeatherDisplayWidget extends StatefulWidget {
  final String city;

  const WeatherDisplayWidget({super.key, required this.city});

  @override
  State<WeatherDisplayWidget> createState() => _WeatherDisplayWidgetState();
}

class _WeatherDisplayWidgetState extends State<WeatherDisplayWidget> {
  // Hanya menggunakan Future.value untuk simulasi loading dan data
  late Future<Map<String, dynamic>> _mockWeatherData;

  @override
  void initState() {
    super.initState();
    // Mensimulasikan data yang dimuat setelah penundaan singkat
    _mockWeatherData = Future.delayed(const Duration(seconds: 1), () => {
      'city': 'Denpasar',
      'temperature': 22,
      'description': 'CLEAR',
      'humidity': 70,
      'wind_speed': 15,
      'pressure': 1013,
      'forecasts': [
        {'time': '13:00', 'temp': 23, 'icon_code': '01d'},
        {'time': '16:00', 'temp': 24, 'icon_code': '01d'},
        {'time': '19:00', 'temp': 23, 'icon_code': '01d'},
        {'time': '22:00', 'temp': 22, 'icon_code': '01d'},
      ],
    });
  }

  // Widget untuk menampilkan detail kecil (Humidity, Wind, Pressure)
  Widget _buildDetailItem({required String label, required String value}) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Widget untuk menampilkan ramalan per jam di bagian bawah
  Widget _buildHourlyForecast(String time, int temp) {
    // Menggunakan ikon matahari/clear karena gambar menunjukkan ikon yang sama untuk semua jam
    const String sunIconPath = 'assets/icons/sun_icon.png'; // Placeholder path

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            time,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const Icon(
            Icons.wb_sunny_sharp, // Menggunakan ikon yang mirip matahari
            color: Colors.white,
            size: 35,
          ),
          Text(
            '$temp°',
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _mockWeatherData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Menampilkan indikator loading dengan latar belakang biru
          return const Scaffold(
            backgroundColor: Color(0xFF4C8DFD), // Warna biru cerah dari gambar
            body: Center(child: CircularProgressIndicator(color: Colors.white)),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red))),
          );
        } else if (snapshot.hasData) {
          final data = snapshot.data!;

          return Scaffold(
            // Menggunakan latar belakang biru cerah
            backgroundColor: const Color(0xFF4C8DFD), 
            body: SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: 20), // Padding atas

                    // --- 1. NAMA KOTA ---
                    Text(
                      data['city'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // --- 2. TEMPERATUR UTAMA ---
                    Text(
                      '${data['temperature']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 140, // Font size besar seperti di gambar
                        fontWeight: FontWeight.w300,
                        height: 0.8, // Mengurangi jarak antar baris
                      ),
                    ),
                    
                    // Simbol derajat yang posisinya dinaikkan
                    Padding(
                      padding: const EdgeInsets.only(left: 105.0, top: 0),
                      child: Text(
                        '°',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 60,
                          fontWeight: FontWeight.w300,
                          backgroundColor: Colors.transparent,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // --- 3. DESKRIPSI CUACA ---
                    Text(
                      data['description'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2,
                      ),
                    ),

                    const Spacer(), // Dorong elemen berikutnya ke bawah

                    // --- 4. BARIS DETAIL (HUMIDITY, WIND, PRESSURE) ---
                    Container(
                      height: 1,
                      color: Colors.white54,
                      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildDetailItem(
                          label: 'HUMIDITY',
                          value: '${data['humidity']}%',
                        ),
                        _buildDetailItem(
                          label: 'WIND',
                          value: '${data['wind_speed']} km/h',
                        ),
                        _buildDetailItem(
                          label: 'PRESSURE',
                          value: '${data['pressure']} hPa',
                        ),
                      ],
                    ),

                    const Spacer(), // Dorong elemen berikutnya ke bawah

                    // --- 5. RAMALAN PER JAM (4 Item) ---
                    Container(
                      height: 120, // Ketinggian untuk list ramalan
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // Pusatkan konten ramalan
                        children: data['forecasts'].map<Widget>((f) {
                          return _buildHourlyForecast(f['time'], f['temp'] as int);
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 30), // Padding bawah
                  ],
                ),
              ),
            ),
          );
        }
        return const Scaffold(body: Center(child: Text('Tidak ada data cuaca')));
      },
    );
  }
}

// Widget Bantuan untuk Detail Cuaca Kecil di Kartu Utama (dipertahankan dan disesuaikan)
class _WeatherDetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherDetailItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.blue[800]),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.black54)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }
}