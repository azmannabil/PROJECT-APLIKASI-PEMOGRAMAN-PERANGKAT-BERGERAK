import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/data_resep.dart';

class ResepLocalDataSource {
  static const _storageKey = 'resepKita_resep';

  Future<List<Resep>> getResep() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Resep.fromMap(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  Future<void> saveResep(List<Resep> daftarResep) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(daftarResep.map((resep) => resep.toMap()).toList());
    await prefs.setString(_storageKey, raw);
  }
}
