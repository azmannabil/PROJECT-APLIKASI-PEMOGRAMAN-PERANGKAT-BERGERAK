import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/views/screens/daftar_resep_screen.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/widgets/kartu_resep.dart';

void main() {
  testWidgets('DaftarResepScreen menampilkan judul dan tombol tambah', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DaftarResepScreen(),
      ),
    );

    expect(find.text('Resepku'), findsOneWidget);
    expect(find.text('Tambahkan Resep'), findsOneWidget);
    expect(find.byType(KartuResep), findsWidgets);
  });
}
