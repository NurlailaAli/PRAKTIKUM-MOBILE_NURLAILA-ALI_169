import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

Future<void> main() async {
  final String api = 'https://hmti-news.hppms-sabala.my.id/api/posts';

  debugPrint('Memulai pengujian URL gambar...');

  try {
    final response = await http.get(Uri.parse(api));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);

      if (data.isEmpty) {
        debugPrint('Tidak ada berita yang ditemukan.');
        return;
      }

      debugPrint('\n--- Hasil Tes URL Gambar ---');
      for (var i = 0; i < data.length; i++) {
        final item = data[i];
        final title = item['title'] ?? 'Tanpa Judul';
        final imagePath = item['image'] ?? '';
        final imageUrl = 'https://hmti-news.hppms-sabala.my.id/public_storage/' + imagePath;

        debugPrint('\nItem ${i + 1}:');
        debugPrint('  Judul: $title');
        debugPrint('  URL Gambar: ${imageUrl.isNotEmpty ? imageUrl : 'Tidak tersedia'}');
      }
      debugPrint('\n--- Akhir Tes ---');
      debugPrint('\nTes selesai. Silakan periksa URL di atas.');
    } else {
      debugPrint('Gagal memuat berita. Kode status: ${response.statusCode}');
      debugPrint('Isi respons: ${response.body}');
    }
  } catch (e) {
    debugPrint('Terjadi error saat pengujian: $e');
  }
}
