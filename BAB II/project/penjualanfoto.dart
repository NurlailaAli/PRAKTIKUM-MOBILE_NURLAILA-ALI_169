import 'dart:async'; // asynchronous

// enum melabeli agar tidak salah penulisan
enum Role { Admin, Pembeli }

// abstract class user
abstract class User {
  String nama;
  Role role;

  User(this.nama, this.role);  // tempat untuk mengisi nilai objek

  void lihatFoto(List<Foto> daftarFoto) {
    print("\nDaftar Foto Tersedia:");
    for (var foto in daftarFoto) {
      print("- ${foto.nama} (${foto.kategori}) : Rp${foto.harga}");
    }
  }
}

// mixin untuk Admin
mixin AdminCRUD on User {
  Future<void> tambahFoto(List<Foto> daftarFoto, Foto foto) async {
    await Future.delayed(Duration(seconds: 1));
    daftarFoto.add(foto);
    print("Admin '${nama}' menambahkan foto '${foto.nama}'.");
  }

  Future<void> ubahFoto(
      List<Foto> daftarFoto, String lama, String baru) async {
    await Future.delayed(Duration(seconds: 1));
    var index = daftarFoto.indexWhere((f) => f.nama == lama);
    if (index != -1) {
      daftarFoto[index].nama = baru;
      print("Admin '${nama}' mengubah foto '$lama' menjadi '$baru'.");
    } else {
      print("Foto '$lama' tidak ditemukan.");
    }
  }

  Future<void> hapusFoto(List<Foto> daftarFoto, String namaFoto) async {
    await Future.delayed(Duration(seconds: 1));
    daftarFoto.removeWhere((f) => f.nama == namaFoto);
    print("Admin '${nama}' menghapus foto '$namaFoto'.");
  }

  void lihatRiwayatPembeli(Pembeli pembeli) {
    print("\n--- Admin Melihat Riwayat Pembelian ${pembeli.nama} ---");
    if (pembeli.riwayatPembelian.isEmpty) {
      print("- Belum ada pembelian");
    } else {
      for (var foto in pembeli.riwayatPembelian) {
        print("- Nama Pembeli : ${pembeli.nama}");
        print("  Foto         : ${foto.nama}");
        print("  Kategori     : ${foto.kategori}");
        print("  Harga        : Rp${foto.harga}\n");
      }
    }
  }

  // Method baru: hapus riwayat pembelian oleh admin
  void hapusRiwayatPembeli(Pembeli pembeli, String namaFoto) {
    pembeli.riwayatPembelian.removeWhere((foto) => foto.nama == namaFoto);
    print("Admin '${nama}' menghapus riwayat pembelian foto '$namaFoto' dari ${pembeli.nama}.");
  }
}

// class foto
class Foto {
  String nama;
  String kategori;
  double harga;
  bool tersedia;

  Foto(this.nama, this.kategori, this.harga, this.tersedia);

  @override
  String toString() =>
      "$nama ($kategori) - Rp$harga : ${tersedia ? 'Tersedia' : 'Habis'}";
}

// --- CLASS ADMIN ---
class Admin extends User with AdminCRUD {
  Admin(String nama) : super(nama, Role.Admin);
}

// --- CLASS PEMBELI ---
class Pembeli extends User {
  List<Foto> riwayatPembelian = [];

  Pembeli(String nama) : super(nama, Role.Pembeli);

  void beliFoto(Foto foto) {
    if (foto.tersedia) {
      riwayatPembelian.add(foto);
      print("$nama membeli foto '${foto.nama}'.");
    } else {
      print("Maaf, foto '${foto.nama}' sedang tidak tersedia.");
    }
  }

  void lihatRiwayat() {
    print("\nRiwayat Pembelian $nama:");
    if (riwayatPembelian.isEmpty) {
      print("- Belum ada pembelian");
    } else {
      for (var foto in riwayatPembelian) {
        print("- Nama Pembeli : $nama");
        print("  Foto         : ${foto.nama}");
        print("  Kategori     : ${foto.kategori}");
        print("  Harga        : Rp${foto.harga}\n");
      }
    }
  }
}

// --- MAIN PROGRAM ---
void main() async {
  print("=== SISTEM PENJUALAN FOTO FOTOGRAFI ===");

  // Data awal
  List<Foto> databaseFoto = [
    Foto("Sunset", "Landscape", 150000, true),
    Foto("Gunung", "Landscape", 200000, true),
    Foto("Langit", "Sky", 180000, true),
  ];

  // Membuat user
  Admin admin = Admin("Laila");
  Pembeli pembeli = Pembeli("Arkan");

  // Admin melihat foto
  admin.lihatFoto(databaseFoto);

  // Admin menambahkan foto
  await admin.tambahFoto(databaseFoto, Foto("Pantai", "Landscape", 120000, true));
  admin.lihatFoto(databaseFoto);

  // Admin mengubah foto
  await admin.ubahFoto(databaseFoto, "Gunung", "Gunung Merapi");
  admin.lihatFoto(databaseFoto);

  // Admin menghapus foto
  await admin.hapusFoto(databaseFoto, "Langit");
  admin.lihatFoto(databaseFoto);

  // Pembeli melihat foto
  pembeli.lihatFoto(databaseFoto);

  // Pembeli membeli foto
  pembeli.beliFoto(databaseFoto[0]); // Sunset
  pembeli.beliFoto(databaseFoto[1]); // Gunung Merapi

  // Admin melihat riwayat pembelian pembeli
  admin.lihatRiwayatPembeli(pembeli);

  // Admin menghapus riwayat pembelian foto "Sunset" milik pembeli Arkan
  admin.hapusRiwayatPembeli(pembeli, "Sunset");

  // Admin melihat kembali riwayat pembelian setelah dihapus
  admin.lihatRiwayatPembeli(pembeli);
}