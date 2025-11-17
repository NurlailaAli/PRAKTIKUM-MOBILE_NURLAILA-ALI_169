// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class ApiService {
  static const String baseUrl = 'https://hmti-news.hppms-sabala.my.id/api';

  static Future<List<Book>> fetchBooks() async {
    final url = Uri.parse('$baseUrl/books');
    final resp = await http.get(url);

    if (resp.statusCode == 200) {
      final body = json.decode(resp.body);
      // Tergantung struktur response API; asumsi: { "data": [...] } atau langsung array
      List data;
      if (body is Map && body['data'] != null) {
        data = body['data'];
      } else if (body is List) {
        data = body;
      } else {
        data = [];
      }

      if (data.isEmpty) return [];
      return data.map((e) => Book.fromJson(Map<String, dynamic>.from(e))).toList();
    } else {
      throw Exception('Gagal fetchBooks: ${resp.statusCode}');
    }
  }

  // 2. GET /books/{id}
 // 2. GET /books/{id}
static Future<Book?> fetchBookById(int id) async {
  final url = Uri.parse('$baseUrl/books/$id');
  final resp = await http.get(url);

  if (resp.statusCode == 200) {
    final body = json.decode(resp.body);

    if (body is Map && body['data'] != null) {
      // ✅ Konversi tipe ke Map<String, dynamic>
      return Book.fromJson(Map<String, dynamic>.from(body['data'] as Map));
    } else if (body is Map) {
      // mungkin langsung object
      return Book.fromJson(Map<String, dynamic>.from(body));
    } else {
      return null;
    }
  } else if (resp.statusCode == 404) {
    return null;
  } else {
    throw Exception('Gagal fetchBookById: ${resp.statusCode}');
  }
}


  // 3. POST /books -> add new book
  static Future<Book> addBook(Book book) async {
    final url = Uri.parse('$baseUrl/books');
    final resp = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(book.toJson()),
    );

    if (resp.statusCode == 201 || resp.statusCode == 200) {
      final body = json.decode(resp.body);
      if (body is Map && body['data'] != null) {
        return Book.fromJson(body['data']);
      } else {
        return Book.fromJson(json.decode(resp.body));
      }
    } else {
      throw Exception('Gagal addBook: ${resp.statusCode} ${resp.body}');
    }
  }

  // 4. PUT /books/{id} -> update
  static Future<Book> updateBook(int id, Book book) async {
    final url = Uri.parse('$baseUrl/books/$id');
    final resp = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(book.toJson()),
    );

    if (resp.statusCode == 200) {
      final body = json.decode(resp.body);
      if (body is Map && body['data'] != null) {
        return Book.fromJson(body['data']);
      } else {
        return Book.fromJson(body);
      }
    } else {
      throw Exception('Gagal updateBook: ${resp.statusCode} ${resp.body}');
    }
  }

  // 5. DELETE /books/{id}
  static Future<bool> deleteBook(int id) async {
    final url = Uri.parse('$baseUrl/books/$id');
    final resp = await http.delete(url);

    if (resp.statusCode == 200 || resp.statusCode == 204) {
      return true;
    } else {
      // Cek body untuk pesan error
      return false;
    }
  }
}