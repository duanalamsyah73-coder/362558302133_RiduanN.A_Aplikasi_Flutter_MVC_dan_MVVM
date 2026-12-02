import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class PengendaliTugas {
  PengendaliTugas(this._repo);

  final RepositoriTugas _repo;
  String? _galat;
  bool _hanyaBelumSelesai = false;

  List<Tugas> get daftar => _repo.daftar;
  String? get galat => _galat;

  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

  bool tambah(String input) {
    _galat = validasiJudul(input);

    if (_galat != null) return false;

    _repo.tambah(input.trim());
    return true;
  }

  void ubahStatus(int id) => _repo.ubahStatus(id);
  bool get hanyaBelumSelesai => _hanyaBelumSelesai;

List<Tugas> get daftarTampil {
  if (!_hanyaBelumSelesai) return daftar;

  return daftar.where((tugas) => !tugas.selesai).toList();
}

void ubahFilter(bool aktif) {
  _hanyaBelumSelesai = aktif;
}
}
