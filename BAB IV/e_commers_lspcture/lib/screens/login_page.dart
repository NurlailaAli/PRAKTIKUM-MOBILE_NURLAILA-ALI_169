import 'package:flutter/material.dart';
import '../admin/admin_shell.dart';
import '../user/user_shell.dart';
import 'register_page.dart';
import '../data/store.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passC = TextEditingController();
  bool isLoading = false;

  /// Authenticate user - HANYA "laila" yang bisa jadi admin
  Future<String?> authenticate(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    // ✅ HARDCODE ADMIN - HANYA "laila" YANG BISA LOGIN AS ADMIN
    if (username == 'laila' && password == 'laila') {
      return 'admin';
    }

    // ✅ Check user terdaftar di Store
    for (final user in Store.I.registeredUsers) {
      if (user.username == username && user.password == password) {
        return user.role;
      }
    }
    return null;
  }

  void login() async {
    final username = usernameC.text.trim();
    final password = passC.text;

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username dan password harus diisi'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => isLoading = true);
    final role = await authenticate(username, password);
    setState(() => isLoading = false);

    if (role == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username atau password salah'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Navigasi sesuai role
    if (role == 'admin') {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const AdminShell()));
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const UserShell()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 198, 212, 252),
      body: SafeArea(
        child: SingleChildScrollView( // TAMBAHKAN INI UNTUK SCROLL
          physics: const ClampingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Header Section
                  const Column(
                    children: [
                      Text(
                        'LStore',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Skuyy login!!!',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Form Section dalam Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Username',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: usernameC,
                            decoration: InputDecoration(
                              hintText: 'Masukkan username',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFF4A6CD4)),
                              ),
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                          ),
                          
                          const SizedBox(height: 16), // DIKURANGI DARI 20 KE 16
                          
                          const Text(
                            'Password',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: passC,
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: 'Masukkan password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFF4A6CD4)),
                              ),
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                          ),
                          
                          const SizedBox(height: 24), // DIKURANGI DARI 30 KE 24
                          
                          // Login Button
                          SizedBox(
                            width: double.infinity,
                            height: 48, // DIKURANGI DARI 50 KE 48
                            child: ElevatedButton(
                              onPressed: isLoading ? null : login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 2, 2, 2),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 2,
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'Masuk',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                          ),
                          
                          // Register Button
                          const SizedBox(height: 16), // DIKURANGI DARI 20 KE 16
                          Center(
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const RegisterPage()),
                                );
                              },
                              child: const Text(
                                'Belum punya akun? Daftar di sini',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 100, 124, 195),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // TAMBAHKAN SPASI DI BAWAH UNTUK MEMASTIKAN TIDAK OVERFLOW
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    usernameC.dispose();
    passC.dispose();
    super.dispose();
  }
}