
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../manager/cubit/cart/cart_cubit.dart';
import '../../manager/cubit/cart/cart_state.dart';
import '../widgets/home_widgets.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeColors.lightBeige,
      appBar: AppBar(
        backgroundColor: HomeColors.lightBeige,
        elevation: 0,
        title: Text(
          'My Cart',
          style: GoogleFonts.dmSerifDisplay(
            fontSize: 24,
            color: HomeColors.darkBrown,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is CartError) {
            return Center(
              child: Text('Something went wrong: ${state.message}'),
            );
          }

          if (state is CartLoaded) {
            final cartItems = state.cartItems;

            if (cartItems.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 65,
                      color: HomeColors.darkBrown.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Your cart is empty!',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: HomeColors.darkBrown,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Add some books to get started.',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: HomeColors.darkBrown.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: cartItems.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final book = cartItems[index];

                  return BookCard(
                    title: book.title,
                    author: book.authors.isNotEmpty
                        ? book.authors.join(', ')
                        : 'Unknown author',
                    price: r'$50',
                    coverUrl: book.coverUrl,

                    // Cart screen doesn't need Favorites state here.
                    isFavorite: false,
                    onFavoriteTap: () {},

                    isInCart: true,
                    onCartTap: () {
                      context.read<CartCubit>().toggleCart(book);
                    },
                  );
                },
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
