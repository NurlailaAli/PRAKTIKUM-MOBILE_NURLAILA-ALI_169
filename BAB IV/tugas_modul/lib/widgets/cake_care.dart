import 'package:flutter/material.dart';

class CakeCareWidget extends StatelessWidget {
  const CakeCareWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),

      // === KONTAINER UTAMA DENGAN GRADASI (BUKAN CARD) ===
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE3F0), // pink muda
              Color(0xFFE0F2FF), // biru muda
            ],
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === HEADER: judul + foto sejajar ===
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(
                    child: Text(
                      'Cara Menyimpan Kue',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/love.jpg',
                      width: 150,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // === END HEADER ===

              // 1) Masukkan ke kulkas
              _buildCakeCareStep(
                icon: Icons.ac_unit,
                stepTitle: 'Masukkan ke kulkas bila perlu.',
                description:
                    'Kue dengan whipped cream, buttercream, cream cheese, ganache, custard, atau topping buah segar simpan di chiller 4–8°C agar tekstur stabil.',
              ),
              const SizedBox(height: 10),

              // 2) Batas konsumsi
              _buildCakeCareStep(
                icon: Icons.timer,
                stepTitle: 'Batas konsumsi.',
                description:
                    'Suhu ruang: habiskan ≤ 2 hari. Di chiller: hingga ± 3 hari (tergantung jenis). Tanpa pengawet, kualitas rasa & tekstur menurun dan risiko mikroba meningkat.',
              ),
              const SizedBox(height: 10),

              // 3) Sajikan
              _buildCakeCareStep(
                icon: Icons.restaurant,
                stepTitle: 'Sajikan pada suhu terbaik.',
                description:
                    'Keluarkan dari kulkas 15–30 menit sebelum disajikan agar rasa dan tekstur optimal.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildCakeCareStep({
    required IconData icon,
    required String stepTitle,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.deepPurple, size: 28),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stepTitle,
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ),
      ],
    );
  }
}