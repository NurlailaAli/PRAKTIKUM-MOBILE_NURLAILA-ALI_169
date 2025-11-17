import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Profile Image - SOLUSI SPESIFIK
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[300],
                ),
                child: ClipOval(
                  child: _buildProfileImage(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Username
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Full Name
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Email Address
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Phone Number
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Website
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Website',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              
              // Save Changes Button
              ElevatedButton(
                onPressed: () {}, 
                child: const Text('Save Changes')
              ),
            ],
          ),
        ),
      ),
    );
  }

  // METHOD KHUSUS UNTUK MEMUAT GAMBAR PROFIL
  Widget _buildProfileImage() {
    try {
      return Image.asset(
        'assets/images/profil.jpeg',
        fit: BoxFit.cover,
        width: 100,
        height: 100,
      );
    } catch (e) {
      // Jika gagal, coba logo.jpg sebagai fallback
      try {
        return Image.asset(
          'assets/images/logo.jpg',
          fit: BoxFit.cover,
          width: 100,
          height: 100,
        );
      } catch (e) {
        // Jika kedua file tidak ada, tampilkan icon
        return const Icon(
          Icons.person,
          size: 50,
          color: Colors.grey,
        );
      }
    }
  }
}