import 'package:flutter/material.dart';
import 'form_resep_screen.dart';

class DetailResepScreen extends StatelessWidget {
  final Map<String, dynamic> resep;

  const DetailResepScreen({super.key, required this.resep});

  void _konfirmasiHapus(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Resep'),
        content: Text('Yakin ingin menghapus resep "${resep['namaResep']}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B2626)),
            onPressed: () {
              // Nanti panggil: context.read<ViewModelDaftarResep>().hapusResep(resep['id']);
              Navigator.pop(ctx); // Tutup dialog
              Navigator.pop(context); // Kembali ke DaftarResepScreen
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> bahanList = List<String>.from(resep['bahan'] ?? [
      '3 ikat kecil Kangkung, potong sesuai selera',
      '3 siung bawang putih, diiris',
      '1/4 sdt garam',
    ]);

    final List<String> langkahList = List<String>.from(resep['caraMembuat'] ?? [
      'Siapkan bahan, cuci bersih kangkung lalu petik daunnya.',
      'Panaskan minyak di wajan, tumis bawang putih hingga harum.',
      'Masukkan kangkung, aduk cepat hingga matang dan sajikan.',
    ]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Header Full-Width + Tombol Kembali
            Stack(
              children: [
                Image.network(
                  resep['gambar'] ?? '',
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: double.infinity,
                    height: 240,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.restaurant, size: 64, color: Colors.grey),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.black45,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

            // Bar Info: Porsi - Nama Resep - Waktu Masak
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 18, color: Colors.black54),
                      const SizedBox(width: 4),
                      Text('${resep['porsi'] ?? 1} Porsi', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  Expanded(
                    child: Text(
                      (resep['namaResep'] ?? 'NAMA RESEP').toString().toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined, size: 18, color: Colors.black54),
                      const SizedBox(width: 4),
                      Text('${resep['waktu'] ?? '30 Menit'}', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            // Bagian Bahan-bahan
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bahan-bahan',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...bahanList.map((item) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Text(item, style: const TextStyle(fontSize: 14)),
                          ),
                          Divider(color: Colors.grey.shade300, height: 1),
                        ],
                      )),

                  const SizedBox(height: 24),

                  // Bagian Cara Membuat
                  const Text(
                    'Cara Membuat',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(langkahList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: const Color(0xFF9E7B78),
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(fontSize: 12, color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              langkahList[index],
                              style: const TextStyle(fontSize: 14, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 24),

                  // 3 Tombol Bawah sesuai Figma (Edit, Hapus, Selesai)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _tombolAksi('Edit', () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FormResepScreen(resepEdit: resep),
                          ),
                        );
                      }),
                      _tombolAksi('Hapus', () => _konfirmasiHapus(context)),
                      _tombolAksi('Selesai', () => Navigator.pop(context)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tombolAksi(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF8B2626),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
    );
  }
}