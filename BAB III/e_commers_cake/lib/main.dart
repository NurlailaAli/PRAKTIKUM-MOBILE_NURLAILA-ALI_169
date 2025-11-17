import 'package:flutter/material.dart';
// ====== CART CORE (tempel di atas void main()) ======
class CartItem {
  CartItem({
    required this.title,
    required this.price,
    required this.imageUrl,
    this.qty = 1,
  });
  final String title;
  final double price;
  final String imageUrl;
  int qty;
}

class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);
  void add(CartItem item) {
    final i = _items.indexWhere((e) => e.title == item.title);
    if (i >= 0) {
      _items[i].qty += item.qty;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }
  void inc(int i) { _items[i].qty++; notifyListeners(); }
  void dec(int i) { _items[i].qty > 1 ? _items[i].qty-- : _items.removeAt(i); notifyListeners(); }
  void removeAt(int i) { _items.removeAt(i); notifyListeners(); }
  int get count => _items.fold(0, (s, it) => s + it.qty);
  double get total => _items.fold(0, (s, it) => s + it.price * it.qty);
}

class CartProvider extends InheritedNotifier<CartController> {
  const CartProvider({super.key, required CartController notifier, required Widget child})
      : super(notifier: notifier, child: child);
  static CartController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CartProvider>()!.notifier!;
}

void addToCart(BuildContext context, CartItem item) {
  CartProvider.of(context).add(item);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('${item.title} ditambahkan ke keranjang')));
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CartProvider(
  notifier: CartController(),
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Sweet Cake Store',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
      fontFamily: 'Poppins',
      useMaterial3: true,
    ),
    home: const SplashScreen(),
  ),
);

  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Setelah 4 detik, pindah ke halaman home
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const CakeHomePage()),
      );
    });

    return Scaffold(
      backgroundColor: Colors.pinkAccent,
      body: Center(
        child: Text(
          'Sweet Cake Store',
          style: TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class CakeHomePage extends StatelessWidget {
  const CakeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text(
          'Sweet Cake Store',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
       actions: [
  const Icon(Icons.notifications_none, color: Colors.black),
  const SizedBox(width: 12),
  IconButton(
    icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
    onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
    },
  ),
  const SizedBox(width: 8),
],

      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- SEARCH BAR --- (and other widgets)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade400),
                        color: Colors.white,
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Search cakes...',
                          border: InputBorder.none,
                          icon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_alt, color: Colors.white),
                  ),
                ],
              ),
            ),

            // --- BANNER PROMO ---
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding:
                  const EdgeInsets.symmetric(horizontal: 50, vertical: 100),
              height: 400,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pinkAccent, Colors.pink.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Text(
                          "Today's Deal",
                          style:
                              TextStyle(color: Colors.white70, fontSize: 45),
                        ),
                        const Text(
                          '50% OFF',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                   ElevatedButton(
  onPressed: () {
    addToCart(
      context,
      CartItem(
        title: 'Featured Strawberry Cake',
        price: 120000,
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
      ),
    );
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.pinkAccent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ),
  child: const Text('BUY IT NOW'),
),

                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrVMEAh-NCvZLFKmU5jdDYuuZxpH056qc0rA&s',
                      width: 200,
                      height: 900,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // --- TOP RATED CAKES ---
            const SectionHeader(title: 'Top Rated Cakes'),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const TopRatedItem(
                    imageUrl:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVeqG3oqolSQCjmYDFVHzBcpKcEWVsDmuWYg&s',
                    name: 'Cake',
                    rating: 4.9,
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            // --- TOP CAKE DESIGNS ---
            const SectionHeader(title: 'Top Cake Designs'),
            const SizedBox(height: 10),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
                return ServiceItem(
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0o7ngXW2qNBWuFFXGkVWSMfsPHQG-dazMsQ&s',
                  name: 'Cake Design',
                  desc: 'Pesan desain kue sesuai keinginanmu.', price: 120000, onOrder: () {  },
                );
              },
            ),

            const SizedBox(height: 25),

            // --- FEATURED CAKES ---
            const SectionHeader(title: 'Featured Cakes'),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(2, 2))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Featured Cake Banner
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Featured Cake Of The Day',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black54),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Flat 60% OFF',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.pinkAccent,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Dapatkan diskon spesial hari ini!',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.black54),
                                ),
                              ],
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                          child: Image.network(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShPo0CLaAzbnkcqqcIzkIRZi10N8ewAgfYsA&s',
                            width: 100,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Partner Section
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(2, 2))
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                              child: Image.network(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYp583oubOAJ-y8CZmCbx7nbe0O51zpzIVrQ&s',
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Miss Zachary Will',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                    ),
                                    Text(
                                      'Beautician',
                                      style:
                                          TextStyle(color: Colors.pinkAccent),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Occaecati aut nam beatae quo non deserunt consequatur.',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 12, right: 12),
                              child: Row(
                                children: const [
                                  Icon(Icons.star,
                                      color: Colors.amber, size: 16),
                                  SizedBox(width: 3),
                                  Text('4.9'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // --- RECOMMENDED CAKES ---
            const SectionHeader(title: 'Recommended Cakes'),
            const SizedBox(height: 10),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16), // Reduced padding
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  return RecommendedCakeItem(
                    imageUrl:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo82dF-5zHW34_Iw_OCHxkcB0fWvjXsev5fw&s',
                    name: 'Cake ${index + 1}',
                    rating: 4.9,
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

Container(
  width: double.infinity,
  color: Colors.lightBlue.shade50,
  padding: const EdgeInsets.all(10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        '🍓 Seasonal Cakes',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),
      Column(
        children: const [
          ProductItemWidget(
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTeTwL5kPbIWOellYm-dg_823HTyOvQ2AvVyg&s',
            title: 'Seasonal Cake 1',
            price: 85000,
          ),
          SizedBox(height: 15),
          ProductItemWidget(
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdGga5rbElp6icf15YuHPbq4w-6RX8VfC-8g&s',
            title: 'Seasonal Cake 2',
            price: 95000,
          ),
          SizedBox(height: 55),
          ProductItemWidget(
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUvnWfQQLwfJKj93JFvxehy9Qg2tYi7o1reQ&s',
            title: 'Seasonal Cake 3',
            price: 105000,
          ),
        ],
      ),
    ],
  ),
)

          ],
        ),
      ),
    );
  }
}

// === WIDGET KECIL ===

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const Text(
            'View All',
            style: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class TopRatedItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double rating;

  const TopRatedItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(imageUrl),
            radius: 35,
          ),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 16),
              Text(rating.toString()),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String desc;
  final double price;
  final VoidCallback onOrder;

  const ServiceItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.desc,
    required this.price,
    required this.onOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(2, 2))
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Image.network(
              imageUrl,
              width: 120,
              height: 190,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    "Cake Designer",
                    style: TextStyle(color: Colors.pinkAccent),
                  ),
                  const SizedBox(height: 6),
                  Text(desc, style: const TextStyle(fontSize: 12)),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const Text("4.9"),
                      const Spacer(),
                      Text(
                        'Rp ${price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.pinkAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: onOrder,          // <<< PAKAI CALLBACK
                        child: const Text("Order Now"),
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
  }
}

class ProductItemWidget extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double price;

  const ProductItemWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2))
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 500,  // Adjust image height as needed
              width: double.infinity,  // Full width
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 5),  // Space between the image and text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 52.0),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.center,  // Center the title
            ),
          ),
          const SizedBox(height: 5),  // Space between title and price
          Text(
            "Rp ${price.toStringAsFixed(0)}",
            style: const TextStyle(color: Colors.pinkAccent, fontSize: 14),
          ),
          const SizedBox(height: 2),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
            ),
            onPressed: () {},
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }
}

class RecommendedCakeItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double rating;

  const RecommendedCakeItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // gambar ikut tinggi kartu, tidak fixed 400x400 lagi
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(rating.toString()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  minimumSize: const Size.fromHeight(32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text('Order Now'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartProvider.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Keranjang kosong.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                 itemBuilder: (context, index) {
  final price = 150000 + index * 10000;
  final img = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0o7ngXW2qNBWuFFXGkVWSMfsPHQG-dazMsQ&s';
  final name = 'Cake Design ${index + 1}';

  return ServiceItem(
    imageUrl: img,
    name: name,
    desc: 'Pesan desain kue sesuai keinginanmu.',
    price: price.toDouble(),
    onOrder: () {
      addToCart(
        context,
        CartItem(title: name, price: price.toDouble(), imageUrl: img),
      );
    },
  );
}

                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('Total: Rp ${cart.total.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Checkout dummy dulu, santai.')),
                          );
                        },
                        child: const Text('Checkout'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}