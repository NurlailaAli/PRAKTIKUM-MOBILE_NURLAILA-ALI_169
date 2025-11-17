import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'models.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

class AdminProfile {
  String name;
  String briva;

  AdminProfile({
    required this.name,
    required this.briva,
  });
}

class Store extends ChangeNotifier {
  static final Store _instance = Store._internal();
  factory Store() => _instance;
  
  Store._internal() {
    _loadInitialData();
  }

  static Store get I => _instance;

  late AdminProfile admin;
  late List<PhotoItem> photos;
  late List<AppOrder> orders;  // Ganti dari Order ke AppOrder
  late List<UserAccount> registeredUsers = [];

  void _loadInitialData() {
    admin = AdminProfile(
      name: 'LStore',
      briva: '128572893',
    );
    
    photos = [
      PhotoItem(
        id: 'seed1',
        title: 'Sunset di Pantai',
        desc: 'Pemandangan matahari terbenam yang indah di tepi pantai',
        price: 150000,
        imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
        bytes: null,
        ownerName: 'LStore',
      ),
    ];
    
    orders = [];
  }

  // === ADMIN METHODS ===
  void updateAdmin({required String name, required String briva}) {
    admin.name = name;
    admin.briva = briva;
    notifyListeners();
  }

  // === USER MANAGEMENT ===
  Future<bool> registerUser({
    required String username, 
    required String password, 
    required String email
  }) async {
    try {
      // 1. Buat user di Firebase Authentication
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
  
      // 2. Simpan data user ke Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
            'username': username,
            'email': email,
            'createdAt': DateTime.now(),
            'role': 'user',
          });
  
      // 3. Update state lokal
      registeredUsers.add(UserAccount(
        username: username,
        password: password,
        email: email,
        role: 'user',
      ));
      
      notifyListeners();
      return true; // Pastikan mengembalikan boolean
    } on FirebaseAuthException catch (e) {
      // Re-throw error sebagai string
      throw 'Error: ${e.message}';
    }
  }

  Future<String?> authenticateUser(String email, String password) async {
    try {
      // Hardcoded admin fallback - case insensitive check
      if (email.toLowerCase() == 'lstore' && password == 'LStore') {
        return 'admin';
      }
  
      // Login dengan Firebase
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Ambil role dari Firestore
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        
        return doc.data()?['role'] ?? 'user';
      }
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw 'Email tidak ditemukan';
      } else if (e.code == 'wrong-password') {
        throw 'Password salah';
      }
      throw 'Login gagal: ${e.message}';
    } catch (e) {
      throw 'Terjadi kesalahan: $e';
    }
  }

  // === PHOTO METHODS ===
  void addPhoto({
    required String title,
    required String desc,
    required int price,
    required Uint8List bytes,
  }) {
    final item = PhotoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      desc: desc,
      price: price,
      bytes: bytes,
      imageUrl: null,
      ownerName: admin.name,
    );
    photos = [item, ...photos];
    notifyListeners();
  }

  void editPhoto(
    PhotoItem target, {
    String? title,
    String? desc,
    int? price,
    Uint8List? bytes,
  }) {
    photos = photos.map((e) {
      if (e.id != target.id) return e;
      return e.copyWith(
        title: title,
        desc: desc,
        price: price,
        bytes: bytes,
        ownerName: admin.name,
      );
    }).toList();
    notifyListeners();
  }

  void deletePhoto(PhotoItem target) {
    photos = photos.where((e) => e.id != target.id).toList();
    notifyListeners();
  }

  // === ORDER METHODS ===
  void addOrder({
    required PhotoItem photo,
    required String buyerName,
    required String buyerEmail,
  }) {
    final o = AppOrder(  // Ganti dari Order ke AppOrder
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      photo: photo,
      buyerName: buyerName,
      buyerEmail: buyerEmail,
      createdAt: DateTime.now(),
      status: OrderStatus.process,
    );
    orders = [o, ...orders];
    notifyListeners();
  }

  // ... existing code ...
void updateOrderStatus(AppOrder order, OrderStatus status) {
  orders = orders.map((e) {
    return e.id == order.id ? e.copyWith(status: status) : e;
  }).toList();
  notifyListeners();
}

  static getPurchasedItems() {}
// ... existing code ...
}