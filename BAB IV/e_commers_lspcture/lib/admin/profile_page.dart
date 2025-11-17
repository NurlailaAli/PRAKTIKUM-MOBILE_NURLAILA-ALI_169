import 'package:flutter/material.dart';
import '../data/store.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final brivaC = TextEditingController(text: Store.I.admin.briva);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Profil Admin', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              
              // ✅ HAPUS LABEL "Nama Admin" - LANGSUNG TAMPILKAN "laila" SAJA
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.grey.shade50,
                ),
                child: const Text(
                  'laila', // ← LANGSUNG NAMA "laila" TANPA LABEL
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),

              const SizedBox(height: 12),
              const Text('PIN Nomor BRIVA Bank'), 
              const SizedBox(height: 6),
              TextField(
                controller: brivaC,
                decoration: const InputDecoration(
                  hintText: 'Masukkan nomor BRIVA',
                ),
              ),
              
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // ✅ Hanya update BRIVA saja, nama tetap "laila"
                    Store.I.updateAdmin(name: 'laila', briva: brivaC.text.trim());
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profil disimpan')),
                    );
                  },
                  child: const Text('Simpan Profil'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}