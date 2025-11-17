import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      title: const Text(
  'Keranjang Belanja',
  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
),

        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contoh daftar item keranjang
            ListView.builder(
              shrinkWrap: true,
              itemCount: 3,  // Jumlah item di keranjang
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: const Text('Cake Item Name'),
                  subtitle: const Text('Price: 90,000'),
                  trailing: const Icon(Icons.remove_circle_outline),
                );
              },
            ),
            const SizedBox(height: 20),
            // Tombol Checkout
            ElevatedButton(
              onPressed: () {
                // Aksi checkout bisa ditambahkan di sini
                print('Checkout pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Proceed to Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
