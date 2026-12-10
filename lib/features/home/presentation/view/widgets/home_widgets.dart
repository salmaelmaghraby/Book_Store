
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:final_project/features/auth/presentation/view/widgets/screen_color_codes.dart';


import '../../manager/cubit/books/books_cubit.dart';


class HomeColors {
  static final beige = ScreenColorCodes.beige;
  static final forestGreen = ScreenColorCodes.forestGreen;

  static const darkBrown = Color(0xFF382F24);
  static const lightBeige = Color(0xFFF5E8D6);
  static const mutedGreen = Color(0xFFE4E6D3);
}

// --------------------------------------------------
// HOME HEADER
// --------------------------------------------------

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello,',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: HomeColors.darkBrown,
                ),
              ),
              Text(
                'Book Lover! 👋',
                style: GoogleFonts.poppins(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: HomeColors.darkBrown,
                ),
              ),
            ],
          ),
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: HomeColors.mutedGreen,
          child: Icon(
            Icons.person_rounded,
            color: HomeColors.forestGreen,
            size: 28,
          ),
        ),
      ],
    );
  }
}

// --------------------------------------------------
// SEARCH BAR
// --------------------------------------------------

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final TextEditingController _searchController =
  TextEditingController();

  void _searchBooks(String value) {
    final query = value.trim();

    if (query.isNotEmpty) {
      context.read<BooksCubit>().loadBooks(query: query);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: HomeColors.lightBeige,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: HomeColors.darkBrown.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: HomeColors.darkBrown,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onSubmitted: _searchBooks,
              cursorColor: ScreenColorCodes.forestGreen,
              decoration: InputDecoration(

                hintText: 'Search for books...',
                hintStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  color: HomeColors.darkBrown.withValues(alpha: 0.55),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: HomeColors.darkBrown,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _searchBooks(_searchController.text),
            icon: Icon(
              Icons.arrow_forward_rounded,
              color: HomeColors.darkBrown,
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// PROMOTIONAL BANNER
// --------------------------------------------------

class HomePromoBanner extends StatelessWidget {
  const HomePromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Container(
        height: 185,
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: HomeColors.forestGreen,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Read More,\nLive Better',
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 22,
                      color: HomeColors.beige,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Your next favorite\nbook is here!',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: HomeColors.beige.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 8),

                ],
              ),
            ),
             Expanded(
              flex: 2,
              child: Icon(
                Icons.auto_stories_rounded,
                size: 75,
                color: Color(0xFFD9C8A8),
              ),
            ),
          ],
        ),
      )
    ;
  }
}

// --------------------------------------------------
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              color: HomeColors.mutedGreen,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              icon,
              size: 29,
              color: HomeColors.forestGreen,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: HomeColors.darkBrown,
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------

class BookCard extends StatelessWidget {
  final String title;
  final String author;
  final String price;
  final int? bookCoverId;
  final String? coverUrl;

  // Favorites
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  // Cart
  final bool isInCart;
  final VoidCallback onCartTap;

  const BookCard({
    super.key,
    required this.title,
    required this.author,
    required this.price,
    this.bookCoverId,
    this.coverUrl,

    required this.isFavorite,
    required this.onFavoriteTap,

    required this.isInCart,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 145,
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: HomeColors.lightBeige,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: HomeColors.darkBrown.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: coverUrl != null && coverUrl!.isNotEmpty
                      ? Image.network(
                    coverUrl!,
                    height: 135,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/images.jpg',
                        height: 135,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      );
                    },
                  )
                      : Image.asset(
                    'assets/images.jpg',
                    height: 135,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Positioned(
                  top: 5,
                  right: 5,
                  child: Container(
                    decoration: BoxDecoration(
                      color: HomeColors.lightBeige,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: onFavoriteTap,
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFavorite ? Colors.red : HomeColors.darkBrown,
                        size: 20,
                      ),
                      padding: const EdgeInsets.all(6),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: HomeColors.darkBrown,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: HomeColors.darkBrown.withValues(alpha: 0.65),
              ),
            ),

            const Spacer(),

            Text(
              price,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: HomeColors.forestGreen,
              ),
            ),
            const SizedBox(height: 6),

            SizedBox(
              width: double.infinity,
              height: 30,
              child: ElevatedButton(
                onPressed: onCartTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isInCart
                      ? HomeColors.darkBrown
                      : HomeColors.forestGreen,
                  foregroundColor: HomeColors.lightBeige,
                  padding: EdgeInsets.zero,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  isInCart ? 'Added' : 'Add to cart',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// --------------------------------------------------
// BOTTOM NAVIGATION BAR (UI ONLY)
// --------------------------------------------------

class HomeBottomNavigationBar extends StatelessWidget {
  const HomeBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: HomeColors.lightBeige,
        border: Border(
          top: BorderSide(
            color: HomeColors.darkBrown.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _BottomNavItem(
            icon: Icons.home_rounded,
            title: 'Home',
            isSelected: true,
            onTap: () {
              Navigator.popUntil(
                context,
                ModalRoute.withName('/home'),
              );
            },
          ),
          _BottomNavItem(
            icon: Icons.favorite_border_rounded,
            title: 'Favorites',
            onTap: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
          _BottomNavItem(
            icon: Icons.shopping_cart_outlined,
            title: 'Cart',
            onTap: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 23,
            color: isSelected
                ? HomeColors.forestGreen
                : HomeColors.darkBrown.withValues(alpha: 0.65),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 9,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected
                  ? HomeColors.forestGreen
                  : HomeColors.darkBrown.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}
