import '../../domain/entities/book_entity.dart';
import '../../domain/repo/favorites_repo.dart';
import '../data_model/book_model.dart';
import '../data_source/local/favorites_local_data_source.dart';

class FavoritesRepoImpl implements FavoritesRepo {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepoImpl({required this.localDataSource});

  @override
  Future<void> addFavorite(BookEntity book) async {
    final bookModel = BookModel.fromEntity(book);
    await localDataSource.addFavorite(bookModel);
  }

  @override
  Future<void> removeFavorite(String bookKey) async {
    await localDataSource.removeFavorite(bookKey);
  }

  @override
  Future<List<BookEntity>> getFavorites() async {
    final bookModels = localDataSource.getFavorites();

    return bookModels.map((book) => book.toEntity()).toList();
  }

  @override
  Future<bool> isFavorite(String bookKey) async {
    return localDataSource.isFavorite(bookKey);
  }
}