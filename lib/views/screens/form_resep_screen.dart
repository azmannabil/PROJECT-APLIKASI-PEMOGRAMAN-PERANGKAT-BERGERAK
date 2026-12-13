import 'package:flutter/material.dart';

class FormResepScreen extends StatefulWidget {
  final Map? resepEdit;

  const FormResepScreen({super.key, this.resepEdit});

  @override
  State<FormResepScreen> createState() => _FormResepScreenState();
}

class _FormResepScreenState extends State<FormResepScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _porsiController;
  late TextEditingController _waktuController;
  late TextEditingController _gambarController;
  late TextEditingController _bahanController;
  late TextEditingController _langkahController;

  bool get isEditMode => widget.resepEdit != null;

  @override
  void initState() {
    super.initState();
    final data = widget.resepEdit;
    _namaController = TextEditingController(text: data?['namaResep'] ?? '');
    _porsiController = TextEditingController(text: (data?['porsi'] ?? '').toString());
    _waktuController = TextEditingController(
      text: (data?['waktu'] ?? '').toString().replaceAll(' Menit', ''),
    );
    _gambarController = TextEditingController(text: data?['gambar'] ?? '');
    _bahanController = TextEditingController(
      text: data?['bahan'] != null ? (data!['bahan'] as List).join('\n') : '',
    );
    _langkahController = TextEditingController(
      text: data?['caraMembuat'] != null ? (data!['caraMembuat'] as List).join('\n') : '',
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _porsiController.dispose();
    _waktuController.dispose();
    _gambarController.dispose();
    _bahanController.dispose();
    _langkahController.dispose();
    super.dispose();
  }

  void _simpanResep() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 210,
                color: const Color(0xFFD9D9D9),
                child: Stack(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.add_circle_outline, size: 32, color: Color(0xFF7B241C)),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _gambarController,
                              textAlign: TextAlign.center,
                              decoration: const InputDecoration(
                                hintText: 'Tempel URL gambar resep di sini',
                                border: InputBorder.none,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 40,
                      left: 16,
                      child: CircleAvatar(
                        backgroundColor: Colors.black38,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 75,
                      child: TextFormField(
                        controller: _porsiController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          hintText: '0 Porsi',
                          isDense: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: _namaController,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        validator: (val) => val == null || val.isEmpty ? 'Wajib diisi' : null,
                        decoration: const InputDecoration(
                          hintText: 'NAMA RESEP?',
                          isDense: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      child: TextFormField(
                        controller: _waktuController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.end,
                        decoration: const InputDecoration(
                          hintText: '0 Menit',
                          isDense: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bahan-bahan',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _bahanController,
                      maxLines: 5,
                      validator: (val) => val == null || val.isEmpty ? 'Isi minimal 1 bahan' : null,
                      decoration: const InputDecoration(
                        hintText: 'Tulis setiap bahan di baris baru...',
                        border: UnderlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Cara Membuat',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _langkahController,
                      maxLines: 5,
                      validator: (val) => val == null || val.isEmpty ? 'Isi langkah pembuatan' : null,
                      decoration: const InputDecoration(
                        hintText: 'Tulis setiap langkah di baris baru...',
                        border: UnderlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: _simpanResep,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8B2626),
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          isEditMode ? 'Simpan' : 'Buat',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}