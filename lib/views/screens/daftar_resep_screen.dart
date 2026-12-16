import 'package:material_ui/material_ui.dart';
import '../../data/database/penyimpanan_data_resep.dart';
import '../../data/repositories/kontrak_resep.dart';
import '../../viewmodels/state_daftar_resep.dart';
import '../../viewmodels/view_daftar_resep.dart';
import '../../widgets/kartu_resep.dart';
import 'detail_resep_screen.dart';
import 'form_resep_screen.dart';

class DaftarResepScreen extends StatefulWidget {
  final ViewModelDaftarResep? viewModel;

  const DaftarResepScreen({super.key, this.viewModel});

  @override
  State<DaftarResepScreen> createState() => _DaftarResepScreenState();
}

class _DaftarResepScreenState extends State<DaftarResepScreen> {
  late final ViewModelDaftarResep _viewModel;
  late final bool _ownsViewModel;

  @override
  void initState() {
    super.initState();
    _ownsViewModel = widget.viewModel == null;
    _viewModel = widget.viewModel ??
        ViewModelDaftarResep(
          repository: RecipeRepositoryImpl(RecipeLocalDataSource()),
        );
    _viewModel.ambilDaftarResep();
  }

  @override
  void dispose() {
    if (_ownsViewModel) {
      _viewModel.dispose();
    }
    super.dispose();
  }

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
                  'ResepKita',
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
                      MaterialPageRoute(
                        builder: (_) => FormResepScreen(viewModel: _viewModel),
                      ),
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
                  child: ListenableBuilder(
                    listenable: _viewModel,
                    builder: (context, _) {
                      final state = _viewModel.state;

                      if (state.status == StatusDaftarResep.loading &&
                          state.daftarResep.isEmpty) {
                        return const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      }

                      if (state.status == StatusDaftarResep.error &&
                          state.daftarResep.isEmpty) {
                        return Center(
                          child: Text(
                            state.pesanError ?? 'Terjadi kesalahan saat memuat resep.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        );
                      }

                      if (state.daftarResep.isEmpty) {
                        return const Center(
                          child: Text(
                            'Belum ada resep.\nTekan "+ Tambahkan Resep" untuk membuat.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: state.daftarResep.length,
                        itemBuilder: (context, index) {
                          final resep = state.daftarResep[index];
                          return KartuResep(
                            namaResep: resep.name,
                            waktuKeterangan: resep.waktu,
                            gambarUrl: resep.gambar,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailResepScreen(
                                    resep: resep,
                                    viewModel: _viewModel,
                                  ),
                                ),
                              );
                            },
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