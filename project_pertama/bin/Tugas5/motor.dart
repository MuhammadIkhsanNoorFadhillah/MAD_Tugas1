import 'kendaraan.dart';

class Motor extends Kendaraan {
  bool _adaKeranjang;

  Motor(String merek, String model, int tahun, this._adaKeranjang)
      : super(merek, model, tahun);

  bool get adaKeranjang => _adaKeranjang;
  set adaKeranjang(bool value) => _adaKeranjang = value;

  @override
  void servis() {
    print("Servis motor ${merek} dilakukan.");
  }

  @override
  void infoKendaraan() {
    String statusKeranjang = _adaKeranjang ? "Dengan Keranjang" : "Tanpa Keranjang";
    print("Motor: ${merek} ${model} (${tahun}) - $statusKeranjang");
  }
}
