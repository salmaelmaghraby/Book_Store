
import '../entities/book_entity.dart';

abstract class CartRepo {
  Future<void> addToCart(BookEntity book);

  Future<void> removeFromCart(String bookKey);

  Future<List<BookEntity>> getCartItems();

  Future<bool> isInCart(String bookKey);
}
