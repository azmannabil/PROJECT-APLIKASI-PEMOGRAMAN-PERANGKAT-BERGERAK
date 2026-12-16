import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/data/repositories/fake_test_resep.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/models/data_resep.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/viewmodels/view_daftar_resep.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/views/screens/daftar_resep_screen.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/widgets/kartu_resep.dart';

void main() {
  testWidgets('DaftarResepScreen menampilkan judul dan tombol tambah', (WidgetTester tester) async {
    final viewModel = ViewModelDaftarResep(
      repository: FakeResepRepository([
        const Resep(
          id: '1',
          name: 'Nasi Goreng Spesial',
          ingredients: 'Nasi\nTelur',
          instructions: 'Goreng semua bahan',
          porsi: 2,
          waktu: '30 Menit',
        ),
      ]),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: DaftarResepScreen(viewModel: viewModel),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ResepKita'), findsOneWidget);
    expect(find.text('Tambahkan Resep'), findsOneWidget);
    expect(find.byType(KartuResep), findsWidgets);
  });
}
