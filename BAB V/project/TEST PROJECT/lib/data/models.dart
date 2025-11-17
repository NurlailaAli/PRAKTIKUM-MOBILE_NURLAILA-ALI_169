import 'dart:typed_data';
import 'package:flutter/material.dart';

class UserAccount {
  final String username;
  final String password;
  final String email;
  final String role;

  const UserAccount({
    required this.username,
    required this.password,
    required this.email,
    required this.role,
  });
}

class PhotoItem {
  final String id;
  final String title;
  final String desc;
  final int price;
  final Uint8List? bytes;
  final String? imageUrl;
  final String ownerName;
  final String? ownerAvatarUrl;

  const PhotoItem({
    required this.id,
    required this.title,
    required this.desc,
    required this.price,
    this.bytes,
    this.imageUrl,
    required this.ownerName,
    this.ownerAvatarUrl,
  });

  ImageProvider get imageProvider {
    if (bytes != null) return MemoryImage(bytes!);
    if (imageUrl != null && imageUrl!.isNotEmpty) return NetworkImage(imageUrl!);
    return const AssetImage('assets/placeholder.png');
  }

  PhotoItem copyWith({
    String? title,
    String? desc,
    int? price,
    Uint8List? bytes,
    String? imageUrl,
    String? ownerName, // ← ✅ PASTIKAN ADA ownerName
    String? ownerAvatarUrl,
  }) {
    return PhotoItem(
      id: id,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      bytes: bytes ?? this.bytes,
      imageUrl: imageUrl ?? this.imageUrl,
      ownerName: ownerName ?? this.ownerName, // ← ✅ INI YANG PENTING
      ownerAvatarUrl: ownerAvatarUrl ?? this.ownerAvatarUrl,
    );
  }
}

enum OrderStatus { process, done }

class AppOrder {
  final String id;
  final PhotoItem photo;
  final String buyerName;
  final String buyerEmail;
  final DateTime createdAt;
  final OrderStatus status;

  const AppOrder({
    required this.id,
    required this.photo,
    required this.buyerName,
    required this.buyerEmail,
    required this.createdAt,
    required this.status,
  });

  AppOrder copyWith({OrderStatus? status}) => AppOrder(
        id: id,
        photo: photo,
        buyerName: buyerName,
        buyerEmail: buyerEmail,
        createdAt: createdAt,
        status: status ?? this.status,
      );
}