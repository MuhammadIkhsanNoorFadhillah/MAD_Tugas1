void main() {
  List<String> daftarMahasiswa = ["Audy", "Naira", "Alya", "Ikhsan", "Ichan"];

  Set<String> mataKuliahUnik = {
    "Pemrograman Web",
    "Basis Data",
    "Jaringan",
    "AI",
    "Statistika"
  };

  Map<String, Map<String, dynamic>> dataMahasiswa = {
    "Audy": {
      "NIM": "2023001",
      "Mata Kuliah": ["Pemrograman Web", "Basis Data", "AI"]
    },
    "Naira": {
      "NIM": "2023002",
      "Mata Kuliah": ["Jaringan", "Pemrograman Web", "Statistika"]
    },
    "Alya": {
      "NIM": "2023003",
      "Mata Kuliah": ["AI", "Basis Data"]
    },
    "Ikhsan": {
      "NIM": "2023004",
      "Mata Kuliah": ["Pemrograman Web", "Jaringan"]
    },
    "Ichan": {
      "NIM": "2023005",
      "Mata Kuliah": ["Statistika", "Pemrograman Web"]
    }
  };

  dataMahasiswa["Fadhil"] = {
    "NIM": "2023006",
    "Mata Kuliah": ["AI", "Basis Data", "Pemrograman Web"]
  };
  daftarMahasiswa.add("Fadhil");

  String mahasiswaDitambah = "Fadhil";
  String mahasiswaDihapus = "Alya";

  dataMahasiswa.remove(mahasiswaDihapus);
  daftarMahasiswa.remove(mahasiswaDihapus);

  print("Daftar Mahasiswa Setelah Perubahan");
  dataMahasiswa.forEach((nama, detail) {
    print("Nama : $nama");
    print("NIM : ${detail["NIM"]}");
    print("Mata Kuliah : ${detail["Mata Kuliah"]}\n");
  });

  print("Informasi Perubahan Data");
  print("Mahasiswa yang ditambah : $mahasiswaDitambah");
  print("Mahasiswa yang dihapus : $mahasiswaDihapus");
}
