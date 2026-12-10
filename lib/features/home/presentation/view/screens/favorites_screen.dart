
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../manager/cubit/favorites/favorites_cubit.dart';
import '../../manager/cubit/favorites/favorites_state.dart';
import '../../manager/cubit/cart/cart_cubit.dart';
import '../../manager/cubit/cart/cart_state.dart';
import '../widgets/home_widgets.dart';
// Adjust this path to your BookCard file.

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeColors.lightBeige,
      appBar: AppBar(
        backgroundColor: HomeColors.lightBeige,
        elevation: 0,
        title: Text(
          'My Favorites',
          style: GoogleFonts.dmSerifDisplay(
            fontSize: 24,
            color: HomeColors.darkBrown,
          ),
        ),
        centerTitle: true,
      ),

      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is FavoritesError) {
            return Center(
              child: Text('Something went wrong: ${state.message}'),
            );
          }

          if (state is FavoritesLoaded) {
            final favorites = state.favorites;

            if (favorites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 65,
                      color: HomeColors.darkBrown.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No favorites yet!',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: HomeColors.darkBrown,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Add books you love to your favorites.',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: HomeColors.darkBrown.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              );
            }

            return BlocBuilder<CartCubit, CartState>(
              builder: (context, cartState) {
                final cartCubit = context.read<CartCubit>();

                final cartKeys = cartCubit.cartItems
                    .map((book) => book.key)
                    .toSet();

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    itemCount: favorites.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final book = favorites[index];

                      return BookCard(
                        title: book.title,
                        author: book.authors.isNotEmpty
                            ? book.authors.join(', ')
                            : 'Unknown author',
                        price: r'$50',
                        coverUrl: book.coverUrl,

                        // Favorites
                        isFavorite: true,
                        onFavoriteTap: () {
                          context
                              .read<FavoritesCubit>()
                              .toggleFavorite(book);
                        },

                        // Cart
                        isInCart: cartKeys.contains(book.key),
                        onCartTap: () {
                          cartCubit.toggleCart(book);
                        },
                      );
                    },
                  ),
                );
              },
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
