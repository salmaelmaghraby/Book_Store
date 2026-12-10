
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../manager/cubit/cart/cart_cubit.dart';
import '../../manager/cubit/cart/cart_state.dart';
import '../../manager/cubit/favorites/favorites_cubit.dart';
import '../../manager/cubit/favorites/favorites_state.dart';
import '../widgets/home_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manager/cubit/books/books_cubit.dart';
import '../../manager/cubit/books/books_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeColors.beige,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(

        child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
      if (notification.metrics.pixels >=
      notification.metrics.maxScrollExtent - 300) {
      context.read<BooksCubit>().loadMoreBooks();
      }

      return false;
      },
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HomeHeader(),

                    const SizedBox(height: 22),

                    const HomeSearchBar(),

                    const SizedBox(height: 20),

                    const HomePromoBanner(),

                    const SizedBox(height: 28),

                    // Categories section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Categories',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: HomeColors.darkBrown,
                          ),
                        ),

                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CategoryItem(
                          icon: Icons.menu_book_rounded,
                          title: 'Fiction',
                          onTap: () {
                            context.read<BooksCubit>().loadBooks(
                              query: 'subject:fiction',
                            );
                          },
                        ),
                        CategoryItem(
                          icon: Icons.account_balance_rounded,
                          title: 'Education',
                          onTap: () {
                            context.read<BooksCubit>().loadBooks(
                              query: 'subject:education',
                            );
                          },
                        ),
                        CategoryItem(
                          icon: Icons.favorite_rounded,
                          title: 'Self-Help',
                          onTap: () {
                            context.read<BooksCubit>().loadBooks(
                              query: 'subject:self-help',
                            );
                          },
                        ),
                        CategoryItem(
                          icon: Icons.spa_rounded,
                          title: 'Fantasy',
                          onTap: () {
                            context.read<BooksCubit>().loadBooks(
                              query: 'subject:fantasy',
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),
                    BlocBuilder<BooksCubit, BooksState>(
                      builder: (context, state) {
                        if (state is BooksLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is BooksFailure) {
                          return Center(
                            child: Text(state.errorMessage),
                          );
                        }

                        if (state is BooksEmpty) {
                          return const Center(
                            child: Text('No books found.'),
                          );
                        }



                        if (state is BooksSuccess) {
                          final books = state.books;

                          return BlocBuilder<FavoritesCubit, FavoritesState>(
                            builder: (context, favoritesState) {
                              final favoritesCubit = context.read<FavoritesCubit>();

                              final favoriteKeys = favoritesCubit.favorites
                                  .map((book) => book.key)
                                  .toSet();

                              return BlocBuilder<CartCubit, CartState>(
                                builder: (context, cartState) {
                                  final cartCubit = context.read<CartCubit>();

                                  final cartKeys = cartCubit.cartItems
                                      .map((book) => book.key)
                                      .toSet();

                                  return GridView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: books.length + (state.isLoadingMore ? 1 : 0),
                                    gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.65,
                                      mainAxisSpacing: 12,
                                      crossAxisSpacing: 12,
                                    ),
                                    itemBuilder: (context, index) {
                                      if (index == books.length) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      }
                                      final book = books[index];

                                      return BookCard(
                                        title: book.title,
                                        author: book.authors.isNotEmpty
                                            ? book.authors.join(', ')
                                            : 'Unknown author',
                                        price: r'$50',
                                        coverUrl: book.coverUrl,

                                        // Favorites
                                        isFavorite: favoriteKeys.contains(book.key),
                                        onFavoriteTap: () {
                                          favoritesCubit.toggleFavorite(book);
                                        },

                                        // Cart
                                        isInCart: cartKeys.contains(book.key),
                                        onCartTap: () {
                                          cartCubit.toggleCart(book);
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          );
                        }

                        return const SizedBox.shrink();
                      }



                    ),

                     SizedBox(height: 0),
                  ],
                ),
              ),)
            ),

            const HomeBottomNavigationBar(),
          ],
        ),
      ),
    );
  }
}
