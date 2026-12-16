import 'package:material_ui/material_ui.dart';
import '../../models/data_resep.dart';
import '../../viewmodels/view_daftar_resep.dart';

class FormResepScreen extends StatefulWidget {
  final Resep? resepEdit;
  final ViewModelDaftarResep viewModel;

  const FormResepScreen({
    super.key,
    this.resepEdit,
    required this.viewModel,
  });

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
    _namaController = TextEditingController(text: data?.name ?? '');
    _porsiController = TextEditingController(
      text: data != null ? data.porsi.toString() : '',
    );
    _waktuController = TextEditingController(
      text: data != null ? data.waktu.replaceAll(' Menit', '').trim() : '',
    );
    _gambarController = TextEditingController(text: data?.gambar ?? '');
    _bahanController = TextEditingController(text: data?.ingredients ?? '');
    _langkahController = TextEditingController(text: data?.instructions ?? '');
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

  Future<void> _simpanResep() async {
    if (!_formKey.currentState!.validate()) return;

    final parsedPorsi = int.tryParse(_porsiController.text.trim()) ?? 1;
    final rawWaktu = _waktuController.text.trim();
    final formattedWaktu = rawWaktu.isEmpty
        ? '30 Menit'
        : rawWaktu.toLowerCase().contains('menit')
            ? rawWaktu
            : '$rawWaktu Menit';

    final resep = Resep(
      id: isEditMode
          ? widget.resepEdit!.id
          : DateTime.now().millisecondsSinceEpoch.toString(),
      name: _namaController.text.trim(),
      category: widget.resepEdit?.category ?? '',
      ingredients: _bahanController.text.trim(),
      instructions: _langkahController.text.trim(),
      description: widget.resepEdit?.description ?? '',
      porsi: parsedPorsi > 0 ? parsedPorsi : 1,
      waktu: formattedWaktu,
      gambar: _gambarController.text.trim(),
    );

    final berhasil = isEditMode
        ? await widget.viewModel.ubahResep(resep)
        : await widget.viewModel.tambahResep(resep);

    if (!mounted) return;
    if (berhasil) {
      Navigator.pop(context);
    } else {
      final pesan = widget.viewModel.state.pesanValidasi ??
          widget.viewModel.state.pesanError ??
          'Gagal menyimpan resep.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
    }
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
                        errorBuilder:(context, errorText) {
                          return Center(
                            child: Text(
                              errorText, textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.red, 
                                fontSize: 14),
                            ),
                          );
                        },
                        validator: (val) => val == null || val.trim().isEmpty ? 'Wajib diisi' : null,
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
                      'Alat dan Bahan',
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