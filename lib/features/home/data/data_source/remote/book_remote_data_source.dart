
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../data_model/book_model.dart';

class BookRemoteDataSource {
  final http.Client client;

  BookRemoteDataSource({required this.client});


  static const String _apiKey = 'AIzaSyCRvl7d4S15-W4SwiYZ0VbaAlgF60Rp3-0';

  Future<List<BookModel>> getBooks(
      String query, {
        int startIndex = 0,
      }) async {
    if (query.trim().isEmpty) {
      throw ArgumentError('Search query cannot be empty');
    }

    final url = Uri.https(
      'www.googleapis.com',
      '/books/v1/volumes',
      {
        'q': query.trim(),
        'maxResults': '20',
        'startIndex': startIndex.toString(),
        'printType': 'books',
        'key': _apiKey,
      },
    );

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load books: ${response.statusCode}',
      );
    }

    final decodedData = jsonDecode(response.body);
    final items = decodedData['items'];

    if (items == null) return [];

    if (items is! List) {
      throw const FormatException('Invalid books list');
    }

    return items
        .whereType<Map<String, dynamic>>()
        .map((bookJson) => BookModel.fromJson(bookJson))
        .toList();
  }
}
