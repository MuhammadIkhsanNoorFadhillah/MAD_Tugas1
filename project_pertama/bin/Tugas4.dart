import 'dart:io';

int hitungTotalGaji(List<int> gajiPegawai) {
  int total = 0;
  for (var gaji in gajiPegawai) {
    total += gaji;
  }
  return total;
}

int hitungTunjangan(String jabatan, {int tunjanganDasar = 500000}) {
  if (jabatan.toLowerCase() == "manager") {
    return tunjanganDasar + 2000000;
  } else if (jabatan.toLowerCase() == "supervisor") {
    return tunjanganDasar + 1000000;
  } else {
    return tunjanganDasar + 500000;
  }
}

int hitungBonus(int tahunKerja) {
  if (tahunKerja <= 0) return 0;
  return 1000000 + hitungBonus(tahunKerja - 1);
}

double hitungGajiBersih(int gaji, double pajak) => gaji - (gaji * pajak);

void main() {
  stdout.write("Masukkan jumlah pegawai: ");
  int jumlahPegawai = int.parse(stdin.readLineSync()!);

  List<Map<String, dynamic>> dataPegawai = [];
  List<int> gajiPegawai = [];

  int i = 1;
  while (i <= jumlahPegawai) {
    print("\nPegawai ke-$i");

    stdout.write("Nama Pegawai: ");
    String nama = stdin.readLineSync()!;

    stdout.write("Jabatan Pegawai (Manager/Supervisor/Staff): ");
    String jabatan = stdin.readLineSync()!;

    stdout.write("Gaji Pokok: ");
    int gaji = int.parse(stdin.readLineSync()!);

    stdout.write("Lama Kerja (tahun): ");
    int tahunKerja = int.parse(stdin.readLineSync()!);

    dataPegawai.add({
      "id": i,
      "nama": nama,
      "jabatan": jabatan,
      "gaji": gaji,
      "tahunKerja": tahunKerja
    });

    gajiPegawai.add(gaji);

    i++;
  }

  print("\nDAFTAR NOMOR PEGAWAI");
  int nomor = 1;
  while (nomor <= jumlahPegawai) {
    print("Pegawai ID: $nomor");
    nomor++;
  }

  print("\nPEGAWAI DENGAN ID GENAP");
  int genap = 1;
  while (genap <= jumlahPegawai) {
    if (genap % 2 == 0) {
      print("Pegawai ID: $genap");
    }
    genap++;
  }

  print("\nPEGAWAI DENGAN ID GANJIL");
  int ganjil = 1;
  while (ganjil <= jumlahPegawai) {
    if (ganjil % 2 != 0) {
      print("Pegawai ID: $ganjil");
    }
    ganjil++;
  }

  print("\nDATA PEGAWAI");
  dataPegawai.forEach((pegawai) {
    int tunjangan = hitungTunjangan(pegawai["jabatan"]);
    int bonus = hitungBonus(pegawai["tahunKerja"]);
    double gajiBersih = hitungGajiBersih(pegawai["gaji"], 0.05); 

    print("ID: ${pegawai['id']}, "
        "Nama: ${pegawai['nama']}, "
        "Jabatan: ${pegawai['jabatan']}, "
        "Gaji Pokok: Rp ${pegawai['gaji']}, "
        "Tunjangan: Rp $tunjangan, "
        "Bonus: Rp $bonus, "
        "Gaji Bersih (setelah pajak 5%): Rp ${gajiBersih.toStringAsFixed(0)}");
  });

  int totalGaji = hitungTotalGaji(gajiPegawai);
  print("\nTOTAL GAJI SEMUA PEGAWAI");
  print("Total Gaji Pegawai (belum termasuk tunjangan & bonus): Rp $totalGaji");
}
