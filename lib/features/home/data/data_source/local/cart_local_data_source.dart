
import 'package:hive/hive.dart';

import '../../data_model/book_model.dart';

class CartLocalDataSource {
  final Box<BookModel> cartBox;

  CartLocalDataSource({required this.cartBox});

  Future<void> addToCart(BookModel book) async {
    await cartBox.put(book.key, book);
  }

  Future<void> removeFromCart(String bookKey) async {
    await cartBox.delete(bookKey);
  }

  List<BookModel> getCartItems() {
    return cartBox.values.toList();
  }

  bool isInCart(String bookKey) {
    return cartBox.containsKey(bookKey);
  }
}
