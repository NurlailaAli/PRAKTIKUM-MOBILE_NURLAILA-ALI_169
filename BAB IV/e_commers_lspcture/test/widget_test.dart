import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e_commers_lspcture/main.dart';

void main() {
  testWidgets('App langsung buka halaman Admin Kelola Foto', (WidgetTester tester) async {
    // Build aplikasi
    await tester.pumpWidget(const App());

    // Verifikasi langsung masuk ke halaman Admin - Kelola Foto
    expect(find.text('Kelola Foto'), findsOneWidget);

    // Verifikasi ada tombol tambah foto
    expect(find.byIcon(Icons.add), findsOneWidget); // ← PERBAIKI: Icons.add (bukan icons.add)

    // Verifikasi ada foto default
    expect(find.text('laila'), findsWidgets);
    expect(find.text('Sunset di Pantai'), findsOneWidget);
  });

  testWidgets('Navigation menu admin bekerja dengan benar', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    // Test navigation ke Notifikasi Pesanan
    await tester.tap(find.byIcon(Icons.notifications_none));
    await tester.pumpAndSettle();
    expect(find.text('Notifikasi Pesanan'), findsOneWidget);

    // Test navigation ke Profil
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Profil Admin'), findsOneWidget);
    expect(find.text('laila'), findsOneWidget);

    // Kembali ke Kelola Foto
    await tester.tap(find.byIcon(Icons.photo_library_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Kelola Foto'), findsOneWidget);
  });

  testWidgets('Dialog tambah foto muncul ketika klik FAB', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    // Klik tombol tambah foto
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Verifikasi dialog tambah foto muncul
    expect(find.text('Tambah Foto Baru'), findsOneWidget);
    expect(find.text('Pilih Gambar dari Galeri'), findsOneWidget);
    expect(find.text('Judul Foto'), findsOneWidget);
    expect(find.text('Harga (Rp)'), findsOneWidget);

    // Tutup dialog
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // Kembali ke halaman Kelola Foto
    expect(find.text('Kelola Foto'), findsOneWidget);
  });
}