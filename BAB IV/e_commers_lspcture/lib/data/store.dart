import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'models.dart';

class AdminProfile {
  String name;
  String briva;

  AdminProfile({required this.name, required this.briva});
}

class Store extends ChangeNotifier {
  static final Store _instance = Store._internal();
  factory Store() => _instance;
  
  Store._internal() {
    admin = AdminProfile(name: 'laila', briva: '128 572 893');
    photos = [
      PhotoItem(
        id: 'seed1',
        title: 'Sunset di Pantai',
        desc: 'Pemandangan matahari terbenam yang indah di tepi pantai',
        price: 150000,
        imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
        bytes: null,
        ownerName: 'laila', // ← PASTIKAN "laila" DI SINI
      ),
    ];
    orders = [];
    registeredUsers = [];
  }

  static Store get I => _instance;

  late AdminProfile admin;
  late List<PhotoItem> photos;
  late List<Order> orders;
  late List<UserAccount> registeredUsers = [];

  // === ADMIN METHODS ===
  void updateAdmin({required String name, required String briva}) {
    admin.name = 'laila';
    admin.briva = briva;
    notifyListeners();
  }

  // === USER MANAGEMENT ===
  bool registerUser({required String username, required String password, required String email}) {
    if (registeredUsers.any((user) => user.username == username)) {
      return false;
    }
    
    registeredUsers.add(UserAccount(
      username: username,
      password: password,
      email: email,
      role: 'user',
    ));
    notifyListeners();
    return true;
  }

  String? authenticateUser(String username, String password) {
    for (var user in registeredUsers) {
      if (user.username == username && user.password == password) {
        return user.role;
      }
    }
    return null;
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
      ownerName: 'laila', // ← PASTIKAN "laila" DI SINI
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
        ownerName: 'laila', // ← ✅ TAMBAHKAN INI - PASTIKAN OWNER NAME "laila"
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
    final o = Order(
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

  void updateOrderStatus(Order order, OrderStatus status) {
    orders = orders.map((e) {
      return e.id == order.id ? e.copyWith(status: status) : e;
    }).toList();
    notifyListeners();
  }
}