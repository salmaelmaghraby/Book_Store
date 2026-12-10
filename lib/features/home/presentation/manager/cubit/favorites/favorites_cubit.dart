import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../domain/entities/book_entity.dart';
import '../../../../domain/use_case/favorites_use_cases.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final AddFavoriteUseCase addFavoriteUseCase;
  final RemoveFavoriteUseCase removeFavoriteUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final IsFavoriteUseCase isFavoriteUseCase;

  FavoritesCubit({
    required this.addFavoriteUseCase,
    required this.removeFavoriteUseCase,
    required this.getFavoritesUseCase,
    required this.isFavoriteUseCase,
  }) : super(FavoritesInitial());

  List<BookEntity> favorites = [];

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());

    try {
      favorites = await getFavoritesUseCase();
      emit(FavoritesLoaded(favorites));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> toggleFavorite(BookEntity book) async {
    try {
      final isFavorite = await isFavoriteUseCase(book.key);

      if (isFavorite) {
        await removeFavoriteUseCase(book.key);
      } else {
        await addFavoriteUseCase(book);
      }

      favorites = await getFavoritesUseCase();
      emit(FavoritesLoaded(favorites));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<bool> checkIsFavorite(String bookKey) {
    return isFavoriteUseCase(bookKey);
  }
}