import 'package:material_ui/material_ui.dart';
import 'views/screens/daftar_resep_screen.dart';

void main() {
  runApp(const ResepkuApp());
}

class ResepkuApp extends StatelessWidget {
  const ResepkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ResepKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF8B2626),
        useMaterial3: true,
      ),
      home: const DaftarResepScreen(),
    );
  }
}