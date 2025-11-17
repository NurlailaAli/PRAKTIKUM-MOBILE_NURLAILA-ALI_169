//enum nilai yg sudah ditetapkan agar tdk terjadi kesalahan penulisan
enum StatusBunga { Segar, Layu, Habis }

//mixin
mixin Kualitas {  //menambahkan method/atribut ke dalam clss tanpa turunan
  double kualitas = 50;

  void tingkatkanKualitas(double nilai) { //meningkatkan kualitas bunga
    kualitas += nilai;
    if (kualitas > 100) kualitas = 100;  
    print("Kualitas sekarang: ${kualitas.toStringAsFixed(1)}%\n"); // tampilkan kualitas dengan 1 desimal
  }
}

//kls abstrack bunga 
abstract class Bunga {
  String nama; // positional argument
  double _harga; // pakai getter/setter
  StatusBunga status; // named argument

  Bunga(this.nama, this._harga, {this.status = StatusBunga.Segar});

  // Getter & Setter
  double get harga => _harga;
  set harga(double h) {
    if (h > 0) _harga = h;
  }

  // Abstract method
  void tampilInfo();
}

//subclass dengan atribut tambahan
class Mawar extends Bunga with Kualitas {
  String warna;

  Mawar(double harga, this.warna) : super("Mawar", harga);

  @override
  void tampilInfo() {
    print("Bunga   : $nama");
    print("Harga   : Rp${_harga.toStringAsFixed(0)}");
    print("Warna   : $warna");
    print("Status  : $status");
  }
}

class Melati extends Bunga with Kualitas {
  int jumlahKelopak;

  Melati(double harga, {required this.jumlahKelopak}) : super("Melati", harga);

  @override
  void tampilInfo() {
    print("Bunga       : $nama");
    print("Harga       : Rp${_harga.toStringAsFixed(0)}");
    print("Kelopak     : $jumlahKelopak");
    print("Status      : $status");
  }
}

//program utama 
void main() {
  var bunga1 = Mawar(50000, "Merah");
  var bunga2 = Melati(30000, jumlahKelopak: 5);

  print("========== DAFTAR BUNGA ==========");
  
  bunga1.tampilInfo(); // menampilkan info bunga1
  bunga1.tingkatkanKualitas(20); // meningkatkan kualitas bunga1
  print(""); // spasi antar bunga

  bunga2.tampilInfo(); // menampilkan info bunga2
  bunga2.tingkatkanKualitas(10); // meningkatkan kualitas bunga2
  print(""); // spasi antar bunga

  // Update status bunga
  bunga1.status = StatusBunga.Layu;
  print("Status baru ${bunga1.nama}: ${bunga1.status}");
}