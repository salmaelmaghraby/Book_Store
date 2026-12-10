
import '../../domain/entities/book_entity.dart';
import '../../domain/repo/cart_repo.dart';
import '../data_model/book_model.dart';
import '../data_source/local/cart_local_data_source.dart';

class CartRepoImpl implements CartRepo {
  final CartLocalDataSource localDataSource;

  CartRepoImpl({required this.localDataSource});

  @override
  Future<void> addToCart(BookEntity book) async {
    final bookModel = BookModel.fromEntity(book);
    await localDataSource.addToCart(bookModel);
  }

  @override
  Future<void> removeFromCart(String bookKey) async {
    await localDataSource.removeFromCart(bookKey);
  }

  @override
  Future<List<BookEntity>> getCartItems() async {
    final books = localDataSource.getCartItems();
    return books.map((book) => book.toEntity()).toList();
  }

  @override
  Future<bool> isInCart(String bookKey) async {
    return localDataSource.isInCart(bookKey);
  }
}
