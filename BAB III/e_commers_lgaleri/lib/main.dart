import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LGalery',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: GalleryPage(),
    );
  }
}

class GalleryPage extends StatefulWidget {
  @override
  _GalleryPageState createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  final List<Map<String, String>> photos = [
    {
      'name': 'Pemandangan',
      'price': 'Rp50.000',
      'description': 'Pemandangan pagi hari di negara Swiss',
      'image': 'pemandangan.jpg',
    },
    {
      'name': 'Fashion',
      'price': 'Rp100.000',
      'description': 'Anaya Fashion terbaru',
      'image': 'fashion.jpg',
    },
    {
      'name': 'Candid',
      'price': 'Rp10.000',
      'description': 'Pretty girl',
      'image': 'candid.jpg',
    },
    {
      'name': 'Astro',
      'price': 'Rp50.000',
      'description': 'Tata surya dunia',
      'image': 'astro.jpg',
    },
    {
      'name': 'Abstract',
      'price': 'Rp50.000',
      'description': 'Tanaman jamur kecil',
      'image': 'abstract.jpg',
    },
    {
      'name': 'Arsitektur',
      'price': 'Rp50.000',
      'description': 'Gedung Perusahaan PT Wijaya',
      'image': 'arsitektur.jpg',
    },
  ];

  TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _filteredPhotos = [];

  // Flag untuk menentukan peran pengguna (Admin/Pembeli)
  bool isAdmin = false;  // Misalnya true untuk admin, false untuk pembeli
  List<Map<String, String>> _orderHistory = [];

  @override
  void initState() {
    super.initState();
    _filteredPhotos = photos;
  }

  void _filterPhotos() {
    setState(() {
      _filteredPhotos = photos
          .where((photo) => photo['name']!.toLowerCase().contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  void _addToOrderHistory(Map<String, String> purchaseData) {
    setState(() {
      _orderHistory.add(purchaseData);
    });

    // Navigasi ke halaman Riwayat Pembelian setelah pengiriman
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OrderHistoryPage(orders: _orderHistory, isAdmin: isAdmin)),
    );
  }

  void _navigateToPurchasePage(Map<String, String> photo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PurchasePage(photo: photo, onPurchaseComplete: _addToOrderHistory),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Selamat Berbelanja di LGalery'),
        backgroundColor: Colors.black,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 22, 128, 209), const Color.fromARGB(255, 224, 99, 191)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (query) => _filterPhotos(),
              decoration: InputDecoration(
                hintText: 'Cari gambar...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: _filteredPhotos.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      _filteredPhotos[index]['image']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          _filteredPhotos[index]['name']!,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _filteredPhotos[index]['price']!,
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          _filteredPhotos[index]['description']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            _navigateToPurchasePage(_filteredPhotos[index]);
                          },
                          child: Text('Beli'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.home),
              onPressed: () {
                // Navigate to Home
              },
            ),
            IconButton(
              icon: Icon(Icons.history),
              onPressed: () {
                // Navigate to Order History
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OrderHistoryPage(orders: _orderHistory, isAdmin: isAdmin)),
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.admin_panel_settings),
              onPressed: () {
                // Navigate to Admin
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Riwayat Pembelian
class OrderHistoryPage extends StatelessWidget {
  final List<Map<String, String>> orders;
  final bool isAdmin;  // Menambahkan parameter isAdmin

  OrderHistoryPage({required this.orders, required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Riwayat Pembelian'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nama Pembeli: ${orders[index]['name']}',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text('Harga: ${orders[index]['price']}'),
                    Text('Email: ${orders[index]['email']}'),
                    Text('Status: ${orders[index]['status']}'),
                    SizedBox(height: 10),
                    if (isAdmin)  // Jika admin, tampilkan tombol hapus dan update status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              // Admin action: Delete order
                              orders.removeAt(index);  // Hapus riwayat pembelian dari list
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Riwayat pembelian dihapus')));
                            },
                            child: Text('Hapus'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              // Admin action: Update Status
                              String newStatus = orders[index]['status'] == 'Menunggu Pembayaran'
                                  ? 'Proses Pembelian'
                                  : 'Pembelian Selesai';
                              orders[index]['status'] = newStatus;  // Update status
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status diperbarui menjadi $newStatus')));
                            },
                            child: Text('Update Status'),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Form Pembelian
class PurchasePage extends StatelessWidget {
  final Map<String, String> photo;
  final Function(Map<String, String>) onPurchaseComplete; // Callback untuk mengirim data

  PurchasePage({required this.photo, required this.onPurchaseComplete});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _photoTitleController = TextEditingController();
  final _photoPriceController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Set default values dari foto yang dipilih
    _photoTitleController.text = photo['name']!;
    _photoPriceController.text = photo['price']!;

    return Scaffold(
      appBar: AppBar(
        title: Text('Beli Foto'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Form Pembelian', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              // Nama Pembeli
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Nama Pembeli', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama pembeli harus diisi';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              // Judul Foto (disabling field)
              TextFormField(
                controller: _photoTitleController,
                decoration: InputDecoration(labelText: 'Judul Foto', border: OutlineInputBorder()),
                enabled: false, // Disabled to prevent editing
              ),
              SizedBox(height: 20),
              // Harga Foto (disabling field)
              TextFormField(
                controller: _photoPriceController,
                decoration: InputDecoration(labelText: 'Harga Foto', border: OutlineInputBorder()),
                enabled: false, // Disabled to prevent editing
              ),
              SizedBox(height: 20),
              // Email
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Email harus diisi dengan benar';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              // Menambahkan field untuk nomor BRIVA (tidak bisa diubah oleh pembeli)
              TextFormField(
                initialValue: 'Bank BRI: 128 4729 2751', // Nomor BRIVA
                decoration: InputDecoration(labelText: 'Nomor BRIVA', border: OutlineInputBorder()),
                enabled: false, // Disabling editing
              ),
              SizedBox(height: 20),
              Text('Harap memasukkan email yang benar untuk pengiriman foto.', style: TextStyle(fontSize: 14, color: Colors.grey)),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Kirim data ke riwayat pembelian
                      onPurchaseComplete({
                        'name': _nameController.text,
                        'price': _photoPriceController.text,
                        'email': _emailController.text,
                        'status': 'Menunggu Pembayaran',
                      });
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data berhasil dikirim')));
                    }
                  },
                  child: Text('Kirim'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, foregroundColor: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}