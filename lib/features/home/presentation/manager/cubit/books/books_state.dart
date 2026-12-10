import '../../../../domain/entities/book_entity.dart';

abstract class BooksState {}

class BooksInitial extends BooksState {}

class BooksLoading extends BooksState {}

class BooksSuccess extends BooksState {
  final List<BookEntity> books;
  final bool isLoadingMore;

  BooksSuccess(
      this.books, {
        this.isLoadingMore = false,
      });
}

class BooksEmpty extends BooksState {}

class BooksFailure extends BooksState {
  final String errorMessage;

  BooksFailure(this.errorMessage);
}