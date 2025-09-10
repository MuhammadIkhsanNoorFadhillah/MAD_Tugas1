import 'mobil.dart';
import 'motor.dart';
import 'garasi.dart';

void main() {
  var garasi = Garasi();

  print("Menambahkan kendaraan ke garasi");
  var mobil1 = Mobil("BMW", "XM", 2022, 4);
  var motor1 = Motor("Yamaha", "R1M", 2015, false);

  garasi.tambahKendaraan(mobil1);
  garasi.tambahKendaraan(motor1);
  garasi.tampilkanKendaraan();
  garasi.servisSemua();
}
