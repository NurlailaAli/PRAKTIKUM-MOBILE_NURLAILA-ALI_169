import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'detail_screen.dart';
import 'edit_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _api = 'https://hmti-news.hppms-sabala.my.id/api/posts';
  static const String _imageBase = 'https://hmti-news.hppms-sabala.my.id/public_storage/';

  int _currentIndex = 0;

  Future<List<Map<String, String>>> fetchNews() async {
    final response = await http.get(Uri.parse(_api));

    if (response.statusCode == 200) {
      try {
        final List<dynamic> data = json.decode(response.body);
        return data.map<Map<String, String>>((item) {
          final img = (item['image'] ?? '').toString().trim();
          final imageUrl = _imageBase + img.replaceFirst(RegExp(r'^/+'), '');

          return {
            'imageUrl': imageUrl,
            'title': item['title']?.toString() ?? 'No Title',
            'author': item['author']?.toString() ?? 'Unknown',
            'description': item['content']?.toString() ?? 'No Description',
            'time': item['updated_at']?.toString() ?? 'Unknown',
          };
        }).toList();
      } catch (e) {
        debugPrint("❌ Error parsing data: $e");
        throw Exception('Failed to parse news data');
      }
    } else {
      debugPrint("❌ Failed to load news with status: ${response.statusCode}");
      throw Exception("Failed to load news");
    }
  }

  @override
  Widget build(BuildContext context) {
    // =====================================================
    // PERBAIKAN: Ganti Profile Page dengan EditProfileScreen
    // =====================================================
    final List<Widget> pages = [
      // ========== PAGE 0: HOME ==========
      FutureBuilder<List<Map<String, String>>>(
        future: fetchNews(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No News Available'));
          } else {
            final news = snapshot.data!;
            return ListView.builder(
              itemCount: news.length,
              itemBuilder: (context, index) {
                final item = news[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 5,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              title: item['title']!,
                              description: item['description']!,
                              imageUrl: item['imageUrl']!,
                            ),
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NetImageOrAvatar(
                            url: item['imageUrl'] ?? '',
                            height: 180,
                            fit: BoxFit.cover,
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              item['title'] ?? '-',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              '${item['author']} • ${item['time']}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),

      // ========== PAGE 1: EXPLORE ==========
      const Center(child: Text('Explore Page')),

      // ========== PAGE 2: BOOKMARK ==========
      const Center(
        child: Text(
          'Bookmark Page (coming soon)',
          style: TextStyle(fontSize: 18),
        ),
      ),

      // ========== PAGE 3: PROFILE ==========
      // ✅ PERBAIKAN: Ganti dengan EditProfileScreen
      EditProfileScreen(), // HAPUS 'const' karena EditProfileScreen butuh BuildContext
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Text(
              'HMTI',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              ' News',
              style: TextStyle(
                  color: Color.fromARGB(255, 242, 24, 144),
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 0, 0)),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 131, 180, 225)),
              child: Text('Pengaturan', style: TextStyle(color: Colors.white)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profil'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => EditProfileScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Pengaturan'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),

bottomNavigationBar: BottomNavigationBar(
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  selectedItemColor: const Color.fromARGB(255, 229, 110, 203),
  unselectedItemColor: Colors.black,
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
    BottomNavigationBarItem(
      icon: Icon(Icons.bookmark_add_sharp), // ✅ Diubah dari bookmark
      label: 'Bookmark'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_3_rounded), // ✅ Diubah dari person
      label: 'Profile'
    ),
  ],
),
    );
  }
}

// Widget NetImageOrAvatar tetap sama...
class NetImageOrAvatar extends StatelessWidget {
  const NetImageOrAvatar({
    super.key,
    required this.url,
    this.height = 180,
    this.fit = BoxFit.cover,
    this.avatarRadius = 32,
  });

  final String url;
  final double height;
  final BoxFit fit;
  final double avatarRadius;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty ||
        !(url.startsWith('http://') || url.startsWith('https://'))) {
      return _brokenAvatar(height: height, radius: avatarRadius);
    }

    return Image.network(
      url,
      height: height,
      width: double.infinity,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _skeleton(height);
      },
      errorBuilder: (context, error, stackTrace) {
        return _brokenAvatar(height: height, radius: avatarRadius);
      },
    );
  }

  Widget _skeleton(double h) => Container(
        height: h,
        width: double.infinity,
        color: Colors.black12,
        alignment: Alignment.center,
        child: const SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );

  Widget _brokenAvatar({required double height, required double radius}) =>
      Container(
        height: height,
        width: double.infinity,
        color: Colors.black12,
        alignment: Alignment.center,
        child: CircleAvatar(
          radius: radius,
          backgroundColor: Colors.white,
          child: const Icon(Icons.broken_image_outlined,
              size: 28, color: Colors.grey),
        ),
      );
}