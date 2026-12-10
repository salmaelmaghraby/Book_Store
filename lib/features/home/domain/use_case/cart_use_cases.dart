
import '../entities/book_entity.dart';
import '../repo/cart_repo.dart';

class AddToCartUseCase {
  final CartRepo cartRepo;

  AddToCartUseCase({required this.cartRepo});

  Future<void> call(BookEntity book) {
    return cartRepo.addToCart(book);
  }
}

class RemoveFromCartUseCase {
  final CartRepo cartRepo;

  RemoveFromCartUseCase({required this.cartRepo});

  Future<void> call(String bookKey) {
    return cartRepo.removeFromCart(bookKey);
  }
}

class GetCartItemsUseCase {
  final CartRepo cartRepo;

  GetCartItemsUseCase({required this.cartRepo});

  Future<List<BookEntity>> call() {
    return cartRepo.getCartItems();
  }
}

class IsInCartUseCase {
  final CartRepo cartRepo;

  IsInCartUseCase({required this.cartRepo});

  Future<bool> call(String bookKey) {
    return cartRepo.isInCart(bookKey);
  }
}
