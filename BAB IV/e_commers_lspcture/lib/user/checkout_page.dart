import 'package:flutter/material.dart';
import '../data/models.dart';
import '../data/store.dart';

class CheckoutPage extends StatelessWidget {
  final PhotoItem photo;
  const CheckoutPage({super.key, required this.photo});

  // Fungsi validasi email
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    final nameC = TextEditingController();
    final emailC = TextEditingController();
    final admin = Store.I.admin;

    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text('Pembelian Foto'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Detail foto
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Image(
                              image: photo.imageProvider, fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(photo.title,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      Text('Pemilik: ${photo.ownerName}',
                          style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 6),
                      Text('Rp ${_rp(photo.price)}',
                          style: const TextStyle(color: Colors.blue)),
                      const SizedBox(height: 6),
                      Text(photo.desc),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Form pembeli dan info pembayaran
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Data Pembeli',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      const Text('Nama Pembeli'),
                      const SizedBox(height: 6),
                      TextField(controller: nameC),
                      const SizedBox(height: 12),
                      const Text('Email'),
                      const SizedBox(height: 6),
                      TextField(
                        controller: emailC,
                        keyboardType: TextInputType.emailAddress, // Keyboard khusus email
                        decoration: const InputDecoration(
                          hintText: 'contoh: nama@email.com',
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text('Informasi Pembayaran',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.credit_card, color: Colors.blue),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Nomor BRIVA Bank\n${admin.briva}',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final name = nameC.text.trim();
                            final email = emailC.text.trim();

                            // ✅ VALIDASI DIPERBAIKI
                            if (name.isEmpty || email.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Harap isi nama dan email'),
                                ),
                              );
                              return;
                            }

                            // ✅ VALIDASI FORMAT EMAIL
                            if (!_isValidEmail(email)) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Format email tidak valid'),
                                ),
                              );
                              return;
                            }

                            // ✅ SIMPAN ORDER KE STORE
                            Store.I.addOrder(
                              photo: photo,
                              buyerName: name,
                              buyerEmail: email,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Pesanan berhasil dibuat!'),
                              ),
                            );

                            Navigator.pop(context);
                          },
                          child: const Text('Pesan Sekarang'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _rp(int n) {
    final s = n.toString();
    return s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.') +
        ',00';
  }
}