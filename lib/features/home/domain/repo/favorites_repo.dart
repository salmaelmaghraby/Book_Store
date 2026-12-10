import '../entities/book_entity.dart';

abstract class FavoritesRepo {
  Future<void> addFavorite(BookEntity book);

  Future<void> removeFavorite(String bookKey);

  Future<List<BookEntity>> getFavorites();

  Future<bool> isFavorite(String bookKey);
}