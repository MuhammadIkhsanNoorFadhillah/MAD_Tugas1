abstract class Kendaraan {
  String _merek;
  String _model;
  int _tahun;

  Kendaraan(this._merek, this._model, this._tahun);

  String get merek => _merek;
  set merek(String value) => _merek = value;
  String get model => _model;
  set model(String value) => _model = value;
  int get tahun => _tahun;
  set tahun(int value) => _tahun = value;

  void servis();
  void infoKendaraan();
}
