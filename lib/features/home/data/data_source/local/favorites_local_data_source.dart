import 'package:hive/hive.dart';

import '../../data_model/book_model.dart';

class FavoritesLocalDataSource {
  final Box<BookModel> favoritesBox;

  FavoritesLocalDataSource({required this.favoritesBox});

  Future<void> addFavorite(BookModel book) async {
    await favoritesBox.put(book.key, book);
  }

  Future<void> removeFavorite(String bookKey) async {
    await favoritesBox.delete(bookKey);
  }

  List<BookModel> getFavorites() {
    return favoritesBox.values.toList();
  }

  bool isFavorite(String bookKey) {
    return favoritesBox.containsKey(bookKey);
  }
}