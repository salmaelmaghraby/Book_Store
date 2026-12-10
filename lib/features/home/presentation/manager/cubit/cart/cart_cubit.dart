
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/book_entity.dart';
import '../../../../domain/use_case/cart_use_cases.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final AddToCartUseCase addToCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final GetCartItemsUseCase getCartItemsUseCase;
  final IsInCartUseCase isInCartUseCase;

  CartCubit({
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
    required this.getCartItemsUseCase,
    required this.isInCartUseCase,
  }) : super(CartInitial());

  List<BookEntity> cartItems = [];

  Future<void> loadCartItems() async {
    emit(CartLoading());

    try {
      cartItems = await getCartItemsUseCase();
      emit(CartLoaded(cartItems));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> toggleCart(BookEntity book) async {
    try {
      final alreadyInCart = await isInCartUseCase(book.key);

      if (alreadyInCart) {
        await removeFromCartUseCase(book.key);
      } else {
        await addToCartUseCase(book);
      }

      cartItems = await getCartItemsUseCase();
      emit(CartLoaded(cartItems));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
