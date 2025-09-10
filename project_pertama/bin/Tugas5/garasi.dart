import 'kendaraan.dart';

class Garasi {
  List<Kendaraan> _daftarKendaraan = [];

  void tambahKendaraan(Kendaraan kendaraan) {
    _daftarKendaraan.add(kendaraan);
  }

  void tampilkanKendaraan() {
    print("Daftar Kendaraan di Garasi:");
    for (var kendaraan in _daftarKendaraan) {
      kendaraan.infoKendaraan();
    }
  }

  void servisSemua() {
    print("Melakukan servis untuk semua kendaraan");
    for (var kendaraan in _daftarKendaraan) {
      kendaraan.servis();
    }
  }
}
