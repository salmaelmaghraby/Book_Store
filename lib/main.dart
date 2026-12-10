
import 'package:final_project/features/auth/data/data_repo/auth_repo_impl.dart';
import 'package:final_project/features/auth/data/data_source/remote_data_source/auth_remote_data_source_impl.dart';
import 'package:final_project/features/auth/domain/use_case/log_in_use_case.dart';
import 'package:final_project/features/auth/domain/use_case/sign_up_use_case.dart';
import 'package:final_project/features/auth/presentation/manager/cubit/auth_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/dependancy_injection/service_locator.dart';
import 'features/home/presentation/manager/cubit/cart/cart_cubit.dart';
import 'features/home/presentation/manager/cubit/favorites/favorites_cubit.dart';
import 'features/home/presentation/view/screens/cart_screen.dart';
import 'features/home/presentation/view/screens/favorites_screen.dart';
import 'firebase_options.dart';

import 'features/auth/presentation/view/screens/log_in_screen.dart';
import 'features/auth/presentation/view/screens/sign_up_screen.dart';

import 'features/home/presentation/view/screens/home_screen.dart';
import 'features/home/presentation/manager/cubit/books/books_cubit.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'features/home/data/data_model/book_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Hive.initFlutter();

  Hive.registerAdapter(BookModelAdapter());

  await Hive.openBox<BookModel>('favorites');
  await Hive.openBox<BookModel>('cart');

  await setupDependencies();

  final authRepo = AuthRepoImpl(
    remoteDataSource: AuthRemoteDataSourceImpl(),
  );



  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(
            signUpUseCase: SignUpUseCase(authRepo: authRepo),
            logInUseCase: LogInUseCase(authRepo: authRepo),
          ),
        ),

        BlocProvider(
          create: (context) =>
          getIt<FavoritesCubit>()..loadFavorites(),
        ),

        BlocProvider(
          create: (context) => getIt<CartCubit>()..loadCartItems(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/signup',
      routes: {
        '/login': (context) => const LogInScreen(),

        '/signup': (context) => const SignUpScreen(),
// book_cubit only handles home_screen
        '/home': (context) => BlocProvider(
          create: (_) => getIt<BooksCubit>()..loadBooks(),
          child: const HomeScreen(),
        ),
        '/favorites': (context) => const FavoritesScreen(),

        '/cart': (context) => const CartScreen(),
      },
      debugShowCheckedModeBanner: false,
      title: 'Book Store',
    );
  }
}
