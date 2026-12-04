import 'package:flutter/material.dart';
import '../../widgets/kartu_resep.dart';
import 'detail_resep_screen.dart';
import 'form_resep_screen.dart';

class DaftarResepScreen extends StatefulWidget {
  const DaftarResepScreen({super.key});

  @override
  State<DaftarResepScreen> createState() => _DaftarResepScreenState();
}

class _DaftarResepScreenState extends State<DaftarResepScreen> {
  final List _dummyResep = [
    {
      'id': '1',
      'namaResep': 'Tumis Kangkung',
      'waktu': '30 Menit',
      'porsi': 3,
      'gambar': 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400',
    },
    {
      'id': '2',
      'namaResep': 'Mango Sticky Rice',
      'waktu': '45 Menit',
      'porsi': 2,
      'gambar': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400',
    },
    {
      'id': '3',
      'namaResep': 'Nasi Goreng Spesial',
      'waktu': '30 Menit',
      'porsi': 3,
      'gambar': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF9E4735),
              Color(0xFFC58C7E),
              Color(0xFFD6B2A8),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Resepku',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Semua Resepmu ada disini',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FormResepScreen()),
                    );
                  },
                  icon: const Icon(Icons.add, color: Colors.white, size: 20),
                  label: const Text(
                    'Tambahkan Resep',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B2626),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: _dummyResep.isEmpty
                      ? const Center(
                          child: Text(
                            'Belum ada resep.\nTekan "+ Tambahkan Resep" untuk membuat.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _dummyResep.length,
                          itemBuilder: (context, index) {
                            final resep = _dummyResep[index];
                            return KartuResep(
                              namaResep: resep['namaResep'],
                              waktuKeterangan: resep['waktu'],
                              gambarUrl: resep['gambar'],
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailResepScreen(resep: resep),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}