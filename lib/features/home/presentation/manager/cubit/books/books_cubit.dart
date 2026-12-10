import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/book_entity.dart';
import '../../../../domain/use_case/get_books_use_case.dart';
import 'books_state.dart';

class BooksCubit extends Cubit<BooksState> {
  final GetBooksUseCase getBooksUseCase;

  BooksCubit({required this.getBooksUseCase})
      : super(BooksInitial());

  static const int pageSize = 20;

  String _currentQuery = 'book';
  int _nextStartIndex = 0;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  Future<void> loadBooks({String query = 'book'}) async {
    _currentQuery = query;
    _nextStartIndex = 0;
    _hasMore = true;
    _isLoadingMore = false;

    emit(BooksLoading());

    try {
      final books = await getBooksUseCase(
        _currentQuery,
        startIndex: 0,
      );

      _nextStartIndex = books.length;
      _hasMore = books.length == pageSize;

      if (books.isEmpty) {
        emit(BooksEmpty());
      } else {
        emit(BooksSuccess(books));
      }
    } catch (e) {
      print('BOOKS ERROR: $e');
      emit(BooksFailure('Failed to load books. Please try again.'));
    }
  }

  Future<void> loadMoreBooks() async {
    if (_isLoadingMore || !_hasMore) return;

    if (state is! BooksSuccess) return;

    final currentBooks = (state as BooksSuccess).books;

    _isLoadingMore = true;

    emit(BooksSuccess(
      currentBooks,
      isLoadingMore: true,
    ));

    try {
      final moreBooks = await getBooksUseCase(
        _currentQuery,
        startIndex: _nextStartIndex,
      );

      _nextStartIndex += moreBooks.length;
      _hasMore = moreBooks.length == pageSize;

      final updatedBooks = [
        ...currentBooks,
        ...moreBooks,
      ];

      emit(BooksSuccess(updatedBooks));
    } catch (e) {
      print('LOAD MORE ERROR: $e');

      // Keep the books already displayed if loading another page fails.
      emit(BooksSuccess(currentBooks));
    } finally {
      _isLoadingMore = false;
    }
  }
}