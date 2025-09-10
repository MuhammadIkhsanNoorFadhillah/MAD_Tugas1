import 'kendaraan.dart';

class Mobil extends Kendaraan {
  int _jumlahPintu;

  Mobil(String merek, String model, int tahun, this._jumlahPintu)
      : super(merek, model, tahun);

  int get jumlahPintu => _jumlahPintu;
  set jumlahPintu(int value) => _jumlahPintu = value;

  @override
  void servis() {
    print("Servis mobil ${merek} dilakukan.");
  }

  @override
  void infoKendaraan() {
    print("Mobil: ${merek} ${model} (${tahun}) - ${_jumlahPintu} Pintu");
  }
}
