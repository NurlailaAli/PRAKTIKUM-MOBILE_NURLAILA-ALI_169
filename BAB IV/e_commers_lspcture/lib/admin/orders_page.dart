import 'package:flutter/material.dart';
import '../data/store.dart';
import '../data/models.dart';

String rp(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    final r = s.length - i;
    b.write(s[i]);
    if (r > 1 && r % 3 == 1) b.write('.');
  }
  return 'Rp ${b.toString()},00';
}

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Store.I;
    return AnimatedBuilder(
      animation: s,
      builder: (_, __) => ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: s.orders.length,
        itemBuilder: (_, i) {
          final o = s.orders.reversed.toList()[i];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(o.photo.title,
                        style:
                            const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('${o.buyerName} • ${o.buyerEmail}',
                        style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 6),
                    Text(rp(o.photo.price),
                        style: const TextStyle(color: Colors.blue)),
                    const SizedBox(height: 10),
                    Row(children: [
                      const Text('Ubah Status: '),
                      const SizedBox(width: 8),
                      DropdownButton<OrderStatus>(
                        value: o.status,
                        items: const [
                          DropdownMenuItem(
                              value: OrderStatus.process,
                              child: Text('Proses Pembelian')),
                          DropdownMenuItem(
                              value: OrderStatus.done,
                              child: Text('Pembelian Selesai')),
                        ],
                        onChanged: (v) {
                          if (v != null) Store.I.updateOrderStatus(o, v);
                        },
                      ),
                    ]),
                    const SizedBox(height: 8),
                    const Text(
                      '⚠ Verifikasi pembayaran & kirim foto ke email pembeli, lalu ubah status menjadi "Pembelian Selesai"',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ]),
            ),
          );
        },
      ),
    );
  }
}
