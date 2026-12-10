import '../entities/book_entity.dart';
import '../repo/favorites_repo.dart';

//AddFavoriteUseCase: saves a book when the user taps the heart.

class AddFavoriteUseCase {
  final FavoritesRepo favoritesRepo;

  AddFavoriteUseCase({required this.favoritesRepo});

  Future<void> call(BookEntity book) {
    return favoritesRepo.addFavorite(book);
  }
}


//RemoveFavoriteUseCase: removes it when the user taps the heart again.
class RemoveFavoriteUseCase {
  final FavoritesRepo favoritesRepo;

  RemoveFavoriteUseCase({required this.favoritesRepo});

  Future<void> call(String bookKey) {
    return favoritesRepo.removeFavorite(bookKey);
  }
}


//GetFavoritesUseCase: retrieves saved books when opening the Favorites screen.
class GetFavoritesUseCase {
  final FavoritesRepo favoritesRepo;

  GetFavoritesUseCase({required this.favoritesRepo});

  Future<List<BookEntity>> call() {
    return favoritesRepo.getFavorites();
  }
}


//IsFavoriteUseCase: checks whether a book is already saved, so its heart appears red on the Home screen
class IsFavoriteUseCase {
  final FavoritesRepo favoritesRepo;

  IsFavoriteUseCase({required this.favoritesRepo});

  Future<bool> call(String bookKey) {
    return favoritesRepo.isFavorite(bookKey);
  }
}