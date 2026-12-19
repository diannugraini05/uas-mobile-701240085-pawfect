import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class StoreInfoScreen extends StatelessWidget {
  const StoreInfoScreen({super.key});

  // Data contoh. Sesuaikan dengan toko yang sebenarnya.
  static const List<(String, String, String)> _services = [
    ('Grooming', 'Potong bulu, bersihkan telinga, dan potong kuku', 'Rp 75.000'),
    ('Mandi', 'Mandi dengan sampo khusus dan pengeringan', 'Rp 50.000'),
    ('Vaksinasi', 'Vaksin dasar untuk kucing dan anjing', 'Rp 120.000'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Info Toko')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.pink,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(Icons.pets, size: 48, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'Pawfect Pet Care',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Care Today, Happy Tomorrow',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.location_on_outlined),
                  title: Text('Alamat'),
                  subtitle: Text('Jl. Contoh No. 12, Kota Jambi'),
                ),
                ListTile(
                  leading: Icon(Icons.access_time),
                  title: Text('Jam buka'),
                  subtitle: Text('Senin - Sabtu, 09.00 - 17.00 WIB'),
                ),
                ListTile(
                  leading: Icon(Icons.phone_outlined),
                  title: Text('Kontak'),
                  subtitle: Text('0812-3456-7890'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Layanan Perawatan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                for (final service in _services)
                  ListTile(
                    title: Text(
                      service.$1,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(service.$2),
                    trailing: Text(
                      service.$3,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.pink,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Harga dapat berubah sewaktu-waktu.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
