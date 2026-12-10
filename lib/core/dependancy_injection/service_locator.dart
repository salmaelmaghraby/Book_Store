
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/home/data/data_repo/cart_repo_impl.dart';
import '../../features/home/data/data_source/local/cart_local_data_source.dart';
import '../../features/home/data/data_source/remote/book_remote_data_source.dart';
import '../../features/home/data/data_repo/book_repo_impl.dart';
import '../../features/home/domain/repo/book_repo.dart';
import '../../features/home/domain/repo/cart_repo.dart';
import '../../features/home/domain/use_case/cart_use_cases.dart';
import '../../features/home/domain/use_case/get_books_use_case.dart';
import '../../features/home/presentation/manager/cubit/books/books_cubit.dart';

import 'package:hive/hive.dart';

import '../../features/home/data/data_model/book_model.dart';
import '../../features/home/data/data_source/local/favorites_local_data_source.dart';
import '../../features/home/data/data_repo/favorites_repo_impl.dart';
import '../../features/home/domain/repo/favorites_repo.dart';
import '../../features/home/domain/use_case/favorites_use_cases.dart';
import '../../features/home/presentation/manager/cubit/cart/cart_cubit.dart';
import '../../features/home/presentation/manager/cubit/favorites/favorites_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {

  // External dependencies
  getIt.registerLazySingleton<http.Client>(
        () => http.Client(),
  );

  // Data source
  getIt.registerLazySingleton<BookRemoteDataSource>(
        () => BookRemoteDataSource(client: getIt()),
  );

  // Repository
  getIt.registerLazySingleton<BookRepo>(
        () => BookRepoImpl(remoteDataSource: getIt()),
  );

  // Use case
  getIt.registerLazySingleton<GetBooksUseCase>(
        () => GetBooksUseCase(bookRepo: getIt()),
  );

  // Cubit
  getIt.registerFactory<BooksCubit>(
        () => BooksCubit(getBooksUseCase: getIt()),
  );

  // Favorites
  getIt.registerLazySingleton<FavoritesLocalDataSource>(
        () => FavoritesLocalDataSource(
      favoritesBox: Hive.box<BookModel>('favorites'),
    ),
  );

  getIt.registerLazySingleton<FavoritesRepo>(
        () => FavoritesRepoImpl(
      localDataSource: getIt(),
    ),
  );

  getIt.registerLazySingleton(
        () => AddFavoriteUseCase(favoritesRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => RemoveFavoriteUseCase(favoritesRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => GetFavoritesUseCase(favoritesRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => IsFavoriteUseCase(favoritesRepo: getIt()),
  );

  getIt.registerFactory(
        () => FavoritesCubit(
      addFavoriteUseCase: getIt(),
      removeFavoriteUseCase: getIt(),
      getFavoritesUseCase: getIt(),
      isFavoriteUseCase: getIt(),
    ),
  );

  // Cart Local Data Source
  getIt.registerLazySingleton<CartLocalDataSource>(
        () => CartLocalDataSource(
      cartBox: Hive.box<BookModel>('cart'),
    ),
  );

// Cart Repository
  getIt.registerLazySingleton<CartRepo>(
        () => CartRepoImpl(
      localDataSource: getIt(),
    ),
  );

// Cart Use Cases
  getIt.registerLazySingleton(
        () => AddToCartUseCase(cartRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => RemoveFromCartUseCase(cartRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => GetCartItemsUseCase(cartRepo: getIt()),
  );

  getIt.registerLazySingleton(
        () => IsInCartUseCase(cartRepo: getIt()),
  );

// Cart Cubit
  getIt.registerFactory(
        () => CartCubit(
      addToCartUseCase: getIt(),
      removeFromCartUseCase: getIt(),
      getCartItemsUseCase: getIt(),
      isInCartUseCase: getIt(),
    ),
  );
}
