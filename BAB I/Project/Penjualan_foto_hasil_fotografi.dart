void main() async {  // asynchronous : menggunakan await(terurut)
  print("=== PENJUALAN FOTO HASIL FOTOGRAFI ===\n");

  // menggunakna tipe data dasar 
  String namaToko = "Laila Photography";
  int jumlahFoto = 3;
  double hargaPerFoto = 150000;
  bool tersedia = true;

  // menampilkan isi variabel 
  print("Toko : $namaToko");
  print("Jumlah Foto : $jumlahFoto");
  print("Harga per Foto : Rp$hargaPerFoto\n");

  // menggunakan operator dan percabangan memeriksa ketersediaan dan total
  double total = jumlahFoto * hargaPerFoto;
  if (tersedia && jumlahFoto > 0) {
    print("Total Pendapatan: Rp$total (Foto siap dijual)\n");
  } else {
    print("Belum ada foto yang bisa dijual\n");
  }
  // Map hargaFoto menyimpan pasangan key-value
  Map<String, double> hargaFoto = {
    "Sunset": 150000,
    "Gunung": 200000,
    "Langit": 180000
  };

  // mengambil setiap key-value map dan menampilkannya satu per satu
  print("\nDaftar Harga:");             
  hargaFoto.forEach((nama, harga) {
    print("- $nama : Rp$harga");
  });

  // Set ini menyimpan foto yang sudah terjual 
  Set<String> terjual = {"Sunset", "Gunung"};
  terjual.add("Sunset"); // duplikat tidak ditambahkan
  print("\nFoto Terjual: $terjual");

  // NULL SAFETY pembeli(kosong) lalu mengecek apakah ada isi atau tidak
  String? pembeli;
  print("\nPembeli: ${pembeli ?? 'Belum ada'}");  // null coalescing operator
  pembeli = "Arkan";
  print("Pembeli Sekarang: $pembeli");

  // LOOPING WHILE untuk mengecek ketersediaan stok
  int stok = 3;
  print("\nMengecek Stok:");
  while (stok > 0) {
    print("Masih ada $stok stok tersedia");
    stok--;
  }

  // ASYNCHRONOUS PROGRAMMING
  print("\nMengambil data foto dari server :");
  await ambilDataFoto();  // Future sebelum melanjutkan ke baris kode berikutnya.

  // --- CRUD FOTO ---
  print("\n--- CRUD FOTO ---\n");
  await tambahFoto("Pantai");
  await ambilDataFoto();
  await ubahFoto("Gunung", "Gunung Merapi");
  await hapusFoto("Langit");
  await ambilDataFoto();
}

// --- Fungsi CRUD ---
List<String> databaseFoto = ["Sunset", "Gunung", "Langit"];

Future<void> tambahFoto(String namaFoto) async {
  await Future.delayed(Duration(seconds: 1));
  databaseFoto.add(namaFoto);
  print("Foto '$namaFoto' berhasil ditambahkan ke server.");
}

Future<void> ambilDataFoto() async {
  await Future.delayed(Duration(seconds: 2));
  print("Data foto di server:");
  for (var foto in databaseFoto) {
    print("- $foto");
  }
}

Future<void> ubahFoto(String lama, String baru) async {
  await Future.delayed(Duration(seconds: 1));
  int index = databaseFoto.indexOf(lama);
  if (index != -1) {
    databaseFoto[index] = baru;
    print("Foto '$lama' berhasil diubah menjadi '$baru'.");
  } else {
    print("Foto '$lama' tidak ditemukan di server.");
  }
}

Future<void> hapusFoto(String namaFoto) async {
  await Future.delayed(Duration(seconds: 1));
  if (databaseFoto.remove(namaFoto)) {
    print("Foto '$namaFoto' berhasil dihapus dari server.");
  } else {
    print("Foto '$namaFoto' tidak ditemukan di server.");
  }
}