import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import '../data/store.dart';
import '../data/models.dart';

class PurchasedProductsPage extends StatelessWidget {
  const PurchasedProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final purchasedOrders = Store.I.orders
        .where((order) => order.status == OrderStatus.done)
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: purchasedOrders.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada produk yang dibeli',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: purchasedOrders.length,
              itemBuilder: (context, index) {
                final order = purchasedOrders[index];
                return _PurchasedPhotoCard(order: order);
              },
            ),
    );
  }
}

class _PurchasedPhotoCard extends StatefulWidget {
  final AppOrder order;

  const _PurchasedPhotoCard({required this.order});

  @override
  State<_PurchasedPhotoCard> createState() => _PurchasedPhotoCardState();
}

class _PurchasedPhotoCardState extends State<_PurchasedPhotoCard> {
  bool _isDownloading = false;

  bool _canDownload() {
    final photo = widget.order.photo;
    return photo.bytes != null && photo.bytes!.isNotEmpty;
  }

  // ✅ **DOWNLOAD METHOD YANG SIMPAN KE GALLERY**
  Future<void> _downloadImage() async {
    if (_isDownloading || !_canDownload()) {
      _showMessage('Foto tidak dapat diunduh. Data tidak tersedia.', isError: true);
      return;
    }

    setState(() => _isDownloading = true);

    try {
      print('🚀 MEMULAI DOWNLOAD...');

      final fileName = _generateFileName();
      final Uint8List bytes = Uint8List.fromList(widget.order.photo.bytes!);

      if (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS) {

        final result = await SaverGallery.saveImage(
          bytes,
          quality: 100,
          fileName: fileName,
          androidRelativePath: "Pictures/LStore",
          skipIfExists: false,
        );
        if (result.isSuccess) {
          print('✅ FOTO BERHASIL DISIMPAN KE GALLERY!');
          print('📍 File: $fileName');
          print('💾 Size: ${(bytes.lengthInBytes / 1024).toStringAsFixed(1)} KB');

          _showMessage('✅ Foto berhasil diunduh! Cek gallery Anda');
        } else {
          print('❌ GAGAL SIMPAN KE GALLERY: ${result.errorMessage}');
          _showMessage('Gagal menyimpan ke gallery: ${result.errorMessage}', isError: true);
        }
      } else {
        if (kIsWeb) {
          // Untuk web, tampilkan pesan bahwa download tidak didukung
          print('❌ DOWNLOAD TIDAK DIDUKUNG DI WEB!');
          _showMessage('Download tidak didukung di web. Gunakan aplikasi mobile untuk mendownload foto.', isError: true);
        } else {
          // Untuk platform lain (desktop), simpan ke internal storage
          final directory = await getApplicationDocumentsDirectory();
          final filePath = '${directory.path}/$fileName';

          final file = File(filePath);
          await file.writeAsBytes(bytes);

          print('✅ FOTO BERHASIL DISIMPAN KE INTERNAL STORAGE!');
          print('📍 Path: $filePath');
          print('💾 Size: ${(bytes.lengthInBytes / 1024).toStringAsFixed(1)} KB');

          _showMessage('✅ Foto berhasil diunduh! Tersimpan di folder aplikasi');
        }
      }

    } catch (e) {
      print('❌ ERROR: $e');
      _showMessage('Gagal mengunduh: $e', isError: true);
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
  }



  String _generateFileName() {
    final photo = widget.order.photo;
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final cleanTitle = photo.title.isEmpty ? 'foto' : photo.title
        .replaceAll(RegExp(r'[<>:"/\\|?*]'), '_')
        .replaceAll(RegExp(r'\s+'), '_');
    
    return 'LStore_${cleanTitle}_$timestamp.jpg';
  }

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildPhotoImage() {
    try {
      if (!_canDownload()) {
        return _buildErrorPlaceholder();
      }
      return Image.memory(
        widget.order.photo.bytes!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorPlaceholder();
        },
      );
    } catch (e) {
      return _buildErrorPlaceholder();
    }
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      color: Colors.grey[200],
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.grey, size: 40),
            SizedBox(height: 8),
            Text(
              'Gambar tidak tersedia',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canDownload = _canDownload();
    final fileSize = _canDownload() ? 
        '${(widget.order.photo.bytes!.lengthInBytes / (1024 * 1024)).toStringAsFixed(2)} MB' : 
        '0 MB';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status pembelian
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '✅ Berhasil dibeli',
                style: TextStyle(
                  color: Colors.green[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Judul produk
            Text(
              widget.order.photo.title.isEmpty ? 'Tanpa Judul' : widget.order.photo.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),

            // Info format dan ukuran
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Format: JPEG (High Quality)',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                Text(
                  'Ukuran file: $fileSize',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Gambar preview
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildPhotoImage(),
              ),
            ),
            const SizedBox(height: 12),

            // Harga
            Text(
              'Rp ${_formatPrice(widget.order.photo.price)}',
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),

            // Tombol Download - SIMPLE DAN PASTI WORK
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canDownload && !_isDownloading ? _downloadImage : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: canDownload ? Colors.green : Colors.grey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isDownloading
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(Colors.white),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text('Mengunduh...'),
                        ],
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.download),
                          SizedBox(width: 8),
                          Text('UNDUH FOTO SEKARANG', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
              ),
            ),
            
            // ✅ INFO: Tersimpan di folder aplikasi atau Download
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.blue[700], size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Foto akan tersimpan di gallery perangkat Anda di folder Pictures/LStore (mobile) atau folder aplikasi (web)',
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }
}