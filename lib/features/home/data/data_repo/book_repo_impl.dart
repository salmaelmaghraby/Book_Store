import '../../domain/entities/book_entity.dart';
import '../../domain/repo/book_repo.dart';
import '../data_source/remote/book_remote_data_source.dart';

class BookRepoImpl implements BookRepo {
  final BookRemoteDataSource remoteDataSource;

  BookRepoImpl({required this.remoteDataSource});

  @override
  Future<List<BookEntity>> getBooks(
      String query, {
        int startIndex = 0,
      }) async {
    final bookModels = await remoteDataSource.getBooks(
      query,
      startIndex: startIndex,
    );

    return bookModels.map((book) => book.toEntity()).toList();
  }
}