import 'package:flutter/foundation.dart';

import '../data/repositories/test_resep.dart';
import '../models/data_resep.dart';
import 'state_daftar_resep.dart';

class ViewModelDaftarResep extends ChangeNotifier {
  // Repository yang disediakan oleh lapisan data.
  final RecipeRepository repository;

  // State aplikasi.
  StateDaftarResep _state = StateDaftarResep();

  ViewModelDaftarResep({required this.repository});

  // Mengambil state agar bisa dibaca oleh View.
  StateDaftarResep get state => _state;

  // Mengubah state dan memberi tahu View.
  void _ubahState(StateDaftarResep stateBaru) {
    _state = stateBaru;
    notifyListeners();
  }

  // =====================================================
  // 1. READ - Mengambil seluruh daftar resep
  // =====================================================

  Future<void> ambilDaftarResep() async {
    _ubahState(
      _state.copyWith(
        status: StatusDaftarResep.loading,
        hapusPesanError: true,
        hapusPesanValidasi: true,
        hapusPesanSukses: true,
      ),
    );

    try {
      final hasil = await repository.getRecipes();

      _ubahState(
        _state.copyWith(
          status: hasil.isEmpty
              ? StatusDaftarResep.empty
              : StatusDaftarResep.success,
          daftarResep: hasil,
        ),
      );
    } catch (e) {
      _ubahState(
        _state.copyWith(
          status: StatusDaftarResep.error,
          pesanError: e.toString(),
        ),
      );
    }
  }

  // =====================================================
  // 2. READ - Mengambil detail resep berdasarkan ID
  // =====================================================

  Future<Recipe?> ambilDetailResep(String id) async {
    try {
      final recipes = await repository.getRecipes();
      Recipe? hasil;
      for (final item in recipes) {
        if (item.id == id) {
          hasil = item;
          break;
        }
      }

      if (hasil == null) {
        _ubahState(
          _state.copyWith(
            pesanError: 'Resep tidak ditemukan.',
            hapusResepTerpilih: true,
          ),
        );
        return null;
      }

      _ubahState(_state.copyWith(resepTerpilih: hasil, hapusPesanError: true));

      return hasil;
    } catch (e) {
      _ubahState(_state.copyWith(pesanError: e.toString()));

      return null;
    }
  }

  // =====================================================
  // 3. VALIDASI - Memeriksa input resep
  // =====================================================

  bool validasiResep(Recipe resep) {
    if (resep.name.trim().isEmpty) {
      _ubahState(
        _state.copyWith(pesanValidasi: 'Nama resep tidak boleh kosong.'),
      );
      return false;
    }

    if (resep.bahanList.isEmpty) {
      _ubahState(
        _state.copyWith(pesanValidasi: 'Bahan resep harus diisi dengan benar.'),
      );
      return false;
    }

    if (resep.langkahList.isEmpty) {
      _ubahState(
        _state.copyWith(pesanValidasi: 'Langkah memasak harus diisi.'),
      );
      return false;
    }

    _ubahState(_state.copyWith(hapusPesanValidasi: true));

    return true;
  }

  // =====================================================
  // 4. CREATE - Menambahkan resep baru
  // =====================================================

  Future<bool> tambahResep(Recipe resep) async {
    if (!validasiResep(resep)) {
      return false;
    }

    _ubahState(
      _state.copyWith(
        status: StatusDaftarResep.loading,
        hapusPesanError: true,
        hapusPesanSukses: true,
      ),
    );

    try {
      await repository.addRecipe(resep);

      // Mengambil ulang daftar resep setelah berhasil disimpan.
      final hasil = await repository.getRecipes();

      _ubahState(
        _state.copyWith(
          status: hasil.isEmpty
              ? StatusDaftarResep.empty
              : StatusDaftarResep.success,
          daftarResep: hasil,
          pesanSukses: 'Resep berhasil ditambahkan.',
        ),
      );

      return true;
    } catch (e) {
      _ubahState(
        _state.copyWith(
          status: StatusDaftarResep.error,
          pesanError: e.toString(),
        ),
      );

      return false;
    }
  }

  // =====================================================
  // 5. UPDATE - Mengubah resep
  // =====================================================

  Future<bool> ubahResep(Recipe resep) async {
    if (!validasiResep(resep)) {
      return false;
    }

    _ubahState(
      _state.copyWith(
        status: StatusDaftarResep.loading,
        hapusPesanError: true,
        hapusPesanSukses: true,
      ),
    );

    try {
      await repository.updateRecipe(resep);

      // Mengambil ulang data setelah diperbarui.
      final hasil = await repository.getRecipes();

      _ubahState(
        _state.copyWith(
          status: hasil.isEmpty
              ? StatusDaftarResep.empty
              : StatusDaftarResep.success,
          daftarResep: hasil,
          resepTerpilih: resep,
          pesanSukses: 'Resep berhasil diperbarui.',
        ),
      );

      return true;
    } catch (e) {
      _ubahState(
        _state.copyWith(
          status: StatusDaftarResep.error,
          pesanError: e.toString(),
        ),
      );

      return false;
    }
  }

  // =====================================================
  // 6. DELETE - Menghapus resep
  // =====================================================

  Future<bool> hapusResep(String id) async {
    _ubahState(
      _state.copyWith(
        status: StatusDaftarResep.loading,
        hapusPesanError: true,
        hapusPesanSukses: true,
      ),
    );

    try {
      await repository.deleteRecipe(id);

      // Mengambil ulang data setelah dihapus.
      final hasil = await repository.getRecipes();

      _ubahState(
        _state.copyWith(
          status: hasil.isEmpty
              ? StatusDaftarResep.empty
              : StatusDaftarResep.success,
          daftarResep: hasil,
          hapusResepTerpilih: true,
          pesanSukses: 'Resep berhasil dihapus.',
        ),
      );

      return true;
    } catch (e) {
      _ubahState(
        _state.copyWith(
          status: StatusDaftarResep.error,
          pesanError: e.toString(),
        ),
      );

      return false;
    }
  }

  // =====================================================
  // 7. RESET - Mengembalikan state ke kondisi awal
  // =====================================================

  void resetState() {
    _ubahState(StateDaftarResep());
  }

  // =====================================================
  // 8. ERROR - Menangani error dari repository
  // =====================================================
  void pesanError(String pesan) {
    _ubahState(
      _state.copyWith(status: StatusDaftarResep.error, pesanError: pesan),
    );
  }
}
