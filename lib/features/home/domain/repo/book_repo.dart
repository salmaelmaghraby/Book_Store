import '../entities/book_entity.dart';

abstract class BookRepo {
  Future<List<BookEntity>> getBooks(
      String query, {
        int startIndex = 0,
      });
}