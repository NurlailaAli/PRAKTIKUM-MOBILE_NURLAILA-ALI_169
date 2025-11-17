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

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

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
          final done = o.status == OrderStatus.done;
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: done
                            ? const Color(0xFFE8FFF0)
                            : const Color(0xFFFFF7E6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        done
                            ? 'Pembelian Selesai'
                            : 'Proses Pembelian',
                        style: TextStyle(
                          color: done
                              ? const Color(0xFF1D7A41)
                              : const Color(0xFFB37500),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ]),
            ),
          );
        },
      ),
    );
  }
}