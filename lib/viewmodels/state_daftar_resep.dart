
import '../models/data_resep.dart';

// Status atau kondisi halaman daftar resep.
enum StatusDaftarResep {
  initial,
  loading,
  success,
  empty,
  error,
}

class StateDaftarResep {
  final StatusDaftarResep status;

  // Menyimpan seluruh daftar resep.
  final List<Resep> daftarResep;

  // Menyimpan resep yang sedang dibuka.
  final Resep? resepTerpilih;

  // Menyimpan pesan kesalahan dari aplikasi.
  final String? pesanError;

  // Menyimpan pesan validasi form.
  final String? pesanValidasi;

  // Menyimpan pesan keberhasilan.
  final String? pesanSukses;

  StateDaftarResep({
    this.status = StatusDaftarResep.initial,
    List<Resep> daftarResep = const [],
    this.resepTerpilih,
    this.pesanError,
    this.pesanValidasi,
    this.pesanSukses,
  }) : daftarResep = List.unmodifiable(daftarResep);

  // Membuat state baru berdasarkan state sebelumnya.
  StateDaftarResep copyWith({
    StatusDaftarResep? status,
    List<Resep>? daftarResep,
    Resep? resepTerpilih,
    String? pesanError,
    String? pesanValidasi,
    String? pesanSukses,
    bool hapusResepTerpilih = false,
    bool hapusPesanError = false,
    bool hapusPesanValidasi = false,
    bool hapusPesanSukses = false,
  }) {
    return StateDaftarResep(
      status: status ?? this.status,
      daftarResep: daftarResep ?? this.daftarResep,
      resepTerpilih: hapusResepTerpilih
          ? null
          : resepTerpilih ?? this.resepTerpilih,
      pesanError: hapusPesanError
          ? null
          : pesanError ?? this.pesanError,
      pesanValidasi: hapusPesanValidasi
          ? null
          : pesanValidasi ?? this.pesanValidasi,
      pesanSukses: hapusPesanSukses
          ? null
          : pesanSukses ?? this.pesanSukses,
    );
    // final berarti variabel hanya dapat diinisialisasi satu kali, 
    // sedangkan const berarti variabel memiliki nilai konstan yang sudah diketahui sejak compile-time.
    // Keduanya tidak dapat diubah setelah ditentukan, tetapi berbeda pada waktu penentuan nilainya
  }
}
