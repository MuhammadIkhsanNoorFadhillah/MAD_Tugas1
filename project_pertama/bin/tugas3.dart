import 'dart:io';

void main() {
  stdout.write("Masukan nama: ");
  String? nama = stdin.readLineSync();

  stdout.write("Masukan nilai: ");
  int nilai = int.parse(stdin.readLineSync()!);

  print("\nEvaluasi Nilai Menggunakan if-else");
  if (nilai >= 90) {
    print("Nama: $nama");
    print("Nilai: $nilai");
    print("Kategori: A - Sangat Baik");
  } else if (nilai >= 80) {
    print("Nama: $nama");
    print("Nilai: $nilai");
    print("Kategori: B - Baik");
  } else if (nilai >= 70) {
    print("Nama: $nama");
    print("Nilai: $nilai");
    print("Kategori: C - Cukup");
  } else if (nilai >= 60) {
    print("Nama: $nama");
    print("Nilai: $nilai");
    print("Kategori: D - Kurang");
  } else {
    print("Nama: $nama");
    print("Nilai: $nilai");
    print("Kategori: E - Gagal");
  }

  print("\nEvaluasi Nilai Menggunakan switch-case");
  switch (nilai ~/ 10) {
    case 10: 
    case 9:
      print("Nama: $nama");
      print("Nilai: $nilai");
      print("Kategori: A");
      break;
    case 8:
      print("Nama: $nama");
      print("Nilai: $nilai");
      print("Kategori: B");
      break;
    case 7:
      print("Nama: $nama");
      print("Nilai: $nilai");
      print("Kategori: C");
      break;
    case 6:
      print("Nama: $nama");
      print("Nilai: $nilai");
      print("Kategori: D");
      break;
    default:
      print("Nama: $nama");
      print("Nilai: $nilai");
      print("Kategori: E");
  }
}
