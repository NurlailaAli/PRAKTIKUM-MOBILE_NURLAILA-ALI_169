import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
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

class ManagePhotosPage extends StatefulWidget {
  const ManagePhotosPage({super.key});
  @override
  State<ManagePhotosPage> createState() => _ManagePhotosPageState();
}

class _ManagePhotosPageState extends State<ManagePhotosPage> {
  final ImagePicker _imagePicker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final s = Store.I;
    return AnimatedBuilder(
      animation: s,
      builder: (_, __) => Scaffold(
        backgroundColor: const Color.fromARGB(255, 198, 212, 252),
        appBar: AppBar(
          // APPBAR TRANSPARAN - TANPA TITLE DAN LEADING
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const SizedBox(),
          leading: const SizedBox(),
        ),
        body: CustomScrollView(
          slivers: [
            // LANGSUNG GRID FOTO - TANPA HEADER
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.68,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final p = s.photos[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 100,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                              child: Image(
                                image: p.imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.title,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        p.desc,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 10,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        rp(p.price),
                                        style: const TextStyle(
                                          color: Colors.blue,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: 26,
                                          child: OutlinedButton(
                                            onPressed: () => _openForm(context, existing: p),
                                            style: OutlinedButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              side: const BorderSide(color: Colors.blue),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                            ),
                                            child: const Icon(Icons.edit, size: 14, color: Colors.blue),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: SizedBox(
                                          height: 26,
                                          child: FilledButton(
                                            onPressed: () => _confirmDelete(context, p),
                                            style: FilledButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              backgroundColor: Colors.red,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                            ),
                                            child: const Icon(Icons.delete, size: 14, color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: s.photos.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 80),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openForm(context),
          icon: const Icon(Icons.add, color: Color.fromARGB(255, 0, 0, 0)),
          label: const Text(
            'Tambah Foto',
            style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
          ),
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, PhotoItem photo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Foto'),
        content: const Text('Apakah Anda yakin ingin menghapus foto ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Store.I.deletePhoto(photo);
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  Future<void> _openForm(BuildContext context, {PhotoItem? existing}) async {
    final titleC = TextEditingController(text: existing?.title ?? '');
    final priceC = TextEditingController(text: (existing?.price ?? 150000).toString());
    final descC = TextEditingController(text: existing?.desc ?? '');
    Uint8List? picked = existing?.bytes;

    Future<void> pickImage() async {
      final XFile? xFile = await _imagePicker.pickImage(source: ImageSource.gallery);
      if (xFile == null) return;
      
      final bytes = await xFile.readAsBytes();
      if (mounted) setState(() => picked = bytes);
    }

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        existing == null ? 'Tambah Foto Baru' : 'Edit Foto',
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F6FB),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: picked == null
                          ? Center(
                              child: TextButton.icon(
                                onPressed: () async {
                                  await pickImage();
                                  setDialogState(() {});
                                },
                                icon: const Icon(Icons.image_outlined, color: Colors.blue),
                                label: const Text('Pilih Gambar dari Galeri'),
                              ),
                            )
                          : Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.memory(picked!, fit: BoxFit.cover),
                                Positioned(
                                  right: 8,
                                  top: 8,
                                  child: FilledButton.icon(
                                    onPressed: () async {
                                      await pickImage();
                                      setDialogState(() {});
                                    },
                                    icon: const Icon(Icons.swap_horiz, color: Colors.white),
                                    label: const Text('Ganti', style: TextStyle(color: Colors.white)),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('Judul Foto'),
                  const SizedBox(height: 6),
                  TextField(controller: titleC),
                  const SizedBox(height: 12),
                  const Text('Harga (Rp)'),
                  const SizedBox(height: 6),
                  TextField(controller: priceC, keyboardType: TextInputType.number),
                  const SizedBox(height: 12),
                  const Text('Deskripsi'),
                  const SizedBox(height: 6),
                  TextField(controller: descC, maxLines: 3),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () {
                  final title = titleC.text.trim().isEmpty ? 'Tanpa Judul' : titleC.text.trim();
                  final price = int.tryParse(priceC.text) ?? 0;
                  final desc = descC.text.trim();
                  
                  if (existing == null) {
                    if (picked == null) return;
                    Store.I.addPhoto(title: title, desc: desc, price: price, bytes: picked!);
                  } else {
                    Store.I.editPhoto(existing, title: title, desc: desc, price: price, bytes: picked);
                  }
                  Navigator.pop(context);
                },
                child: Text(existing == null ? 'Tambah Foto' : 'Simpan Perubahan'),
              ),
            ],
          );
        },
      ),
    );
  }
}