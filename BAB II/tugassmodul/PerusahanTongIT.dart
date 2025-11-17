// --- Kelas ProdukDigital ---
class ProdukDigital {
  String namaProduk;
  double harga;
  String kategori;

  ProdukDigital(this.namaProduk, this.harga, this.kategori);

  // method untuk hitung harga setelah diskon sesuai aturan
  void terapkanDiskon(double persen) {
    if (kategori == "NetworkAutomation") {
      harga = harga - (harga * persen / 100);  //kurang harga dgn diskon
      if (harga < 200000) harga = 200000;  //harga < 200 maka harga ttp 200
    } else if (kategori == "DataManagement" && harga >= 200000) {//harga di kurangi krna hrus < 200
      harga = 199999; 
    }
  }

  // Method untuk menampilkan info produk rapi
  void tampilkanInfo() {
    print("Produk   : $namaProduk");
    print("Kategori : $kategori");
    print("Harga    : Rp${harga.toStringAsFixed(0)}\n");
  }
}

// Abstract Class Karyawan + Subclass dan method bekerja
abstract class Karyawan {
  String nama;
  int umur;
  String peran;
  bool aktif = true;

  Karyawan(this.nama, {required this.umur, required this.peran});
  void bekerja();

  // Method untuk menampilkan info karyawan secara rapi
  void tampilkanInfo() {
    print("Nama   : $nama");
    print("Umur   : $umur");
    print("Peran  : $peran");
    print("Status : ${aktif ? 'Aktif' : 'Non-Aktif'}");
    print("Jenis  : ${this.runtimeType}\n");
  }
}

class KaryawanTetap extends Karyawan {
  KaryawanTetap(String nama, {required int umur, required String peran})
      : super(nama, umur: umur, peran: peran);
  @override
  void bekerja() => print("$nama (Tetap) bekerja rutin setiap hari.\n");
}

class KaryawanKontrak extends Karyawan {
  KaryawanKontrak(String nama, {required int umur, required String peran})
      : super(nama, umur: umur, peran: peran);
  @override
  void bekerja() => print("$nama (Kontrak) bekerja sesuai proyek aktif.\n");
}

// mixin : cara menambahkan atribut/method ke kls lain tnpa turunan
mixin Kinerja {
  double produktivitas = 100;
  DateTime? terakhirUpdate;

  // Method untuk memperbarui produktivitas manager
  void perbaruiProduktivitas(double kenaikan) {   //cek trkhir kali perbarui
    var now = DateTime.now();
    if (terakhirUpdate == null || now.difference(terakhirUpdate!).inDays >= 30) { //jika pernh/lebih 30 hari
      produktivitas += kenaikan;
      if (produktivitas > 100) produktivitas = 100; //menaikan produktifitas
      terakhirUpdate = now;  //trkhir blm 30 hari
      print("Produktivitas diperbarui: ${produktivitas.toStringAsFixed(1)}%\n");
    } else {
      print("Belum 30 hari sejak pembaruan terakhir.\n");
    }
  }

  // Mengecek peran karyawan lihat nilai produktivitas 
  void cekProduktivitasManager(String peran) { 
    if (peran == "Manager" && produktivitas < 85) { //minimal 85%
      print("⚠️ Produktivitas Manager harus minimal 85!\n");
    }
  }

  // Method menampilkan produktivitas rapi
  void tampilkanProduktivitas(String nama, String peran) {
    print("Nama          : $nama");
    print("Peran         : $peran");
    print("Produktivitas : ${produktivitas.toStringAsFixed(1)}%\n");
  }
}

// clss menager turunn karyawan tetap dan 
class Manager extends KaryawanTetap with Kinerja {
  Manager(String nama, {required int umur}) : super(nama, umur: umur, peran: "Manager");
}

//Enum nilai ketetapan Class Proyek agar tidak salah tulis
enum FaseProyek { Perencanaan, Pengembangan, Evaluasi } 

class Proyek {
  FaseProyek fase = FaseProyek.Perencanaan;
  int jumlahKaryawan;
  int lamaHari;

  Proyek(this.jumlahKaryawan, this.lamaHari);

  // Syarat untuk pindah fase proyek
  void cekFase() {
    if (fase == FaseProyek.Perencanaan && jumlahKaryawan >= 5) { //karyawan >=5 pindah pengembangan
      fase = FaseProyek.Pengembangan;
      print("Fase proyek sekarang: Pengembangan\n");
    } else if (fase == FaseProyek.Pengembangan && lamaHari > 45) {//lama project > 45 hari pindah evaluasi
      fase = FaseProyek.Evaluasi;
      print("Fase proyek sekarang: Evaluasi\n");
    }
  }

  // Method menambah hari proyek dan otomatis cek fase
  void jalankanHari(int hari) {
    lamaHari += hari;
    print("Proyek berjalan selama $lamaHari hari");
    cekFase();
    tampilkanFase();
  }

  // Method menampilkan info fase proyek rapi
  void tampilkanFase() {
    print("Fase proyek       : ${fase.name}");
    print("Jumlah karyawan   : $jumlahKaryawan");
    print("Lama proyek (hari): $lamaHari\n");
  }
}

// --- Class Perusahaan ---
class Perusahaan {
  String nama;
  List<Karyawan> aktif = [];
  List<Karyawan> nonAktif = [];

  Perusahaan(this.nama);

  // Pengolahan tim 20 karyawan
  void tambahKaryawan(Karyawan k) {
    if (aktif.length < 20) aktif.add(k);
    else { k.aktif = false; nonAktif.add(k); }
  }

  // Tampilkan ringkasan tim perusahaan
  void tampilkanTim() {
    print("Karyawan aktif     : ${aktif.length}");
    print("Karyawan non-aktif : ${nonAktif.length}\n");
  }
}

// --- Program utama ---
void main() {
  print("===== PRODUK DIGITAL =====\n");
  var p1 = ProdukDigital("Data Manager", 150000, "DataManagement");
  var p2 = ProdukDigital("Network Automator", 250000, "NetworkAutomation");
  p1.terapkanDiskon(10); p2.terapkanDiskon(20);
  p1.tampilkanInfo(); p2.tampilkanInfo();

  print("===== KARYAWAN =====\n");
  var t = KaryawanTetap("Budi", umur: 25, peran: "Developer");
  var c = KaryawanKontrak("Sari", umur: 27, peran: "NetworkEngineer");
  t.tampilkanInfo(); c.tampilkanInfo();

  print("===== MANAGER =====\n");
  var m = Manager("Andi", umur: 35);
  m.perbaruiProduktivitas(5); m.cekProduktivitasManager(m.peran);
  m.tampilkanProduktivitas(m.nama, m.peran);

  print("===== PROYEK =====\n");
  var proyek = Proyek(6, 30); // Mulai perencanaan, 6 anggota, 30 hari
  proyek.tampilkanFase();
  proyek.jalankanHari(0);  // Cek bisa pindah fase
  proyek.jalankanHari(20); // Tambah 20 hari → total 50 hari → pindah evaluasi

  print("===== TIM PERUSAHAAN =====\n");
  var tongIT = Perusahaan("TongIT");
  for (int i = 1; i <= 21; i++) tongIT.tambahKaryawan(KaryawanTetap("Karyawan$i", umur: 23, peran: "DevOps"));
  tongIT.tampilkanTim();
}