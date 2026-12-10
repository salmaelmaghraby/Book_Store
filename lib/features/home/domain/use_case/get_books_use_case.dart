import '../entities/book_entity.dart';
import '../repo/book_repo.dart';

class GetBooksUseCase {
  final BookRepo bookRepo;

  GetBooksUseCase({required this.bookRepo});

  Future<List<BookEntity>> call(
      String query, {
        int startIndex = 0,
      }) {
    return bookRepo.getBooks(
      query,
      startIndex: startIndex,
    );
  }
}