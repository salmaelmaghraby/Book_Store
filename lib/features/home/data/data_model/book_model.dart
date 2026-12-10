
import 'package:final_project/features/home/domain/entities/book_entity.dart';
import 'package:hive/hive.dart';

part 'book_model.g.dart';

@HiveType(typeId: 0)
class BookModel {
  @HiveField(0)
  final String key;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<String> authors;

  @HiveField(3)
  final int? coverId;

  @HiveField(4)
  final int? firstPublishYear;

  @HiveField(5)
  final double price;

  @HiveField(6)
  final String? coverUrl;

  const BookModel({
    required this.key,
    required this.title,
    required this.authors,
    this.coverId,
    this.firstPublishYear,
    required this.price,
    this.coverUrl,
  });


  factory BookModel.fromJson(Map<String, dynamic> json) {
    final volumeInfo =
        json['volumeInfo'] as Map<String, dynamic>? ?? {};

    final imageLinks =
    volumeInfo['imageLinks'] as Map<String, dynamic>?;

    final rawCover = imageLinks?['thumbnail']?.toString();

    final publishedDate =
    volumeInfo['publishedDate']?.toString();

    return BookModel(
      key: json['id']?.toString() ?? '',
      title: volumeInfo['title']?.toString() ?? 'Unknown title',

      authors: (volumeInfo['authors'] as List?)
          ?.map((author) => author.toString())
          .toList() ??
          [],

      coverId: null,

      firstPublishYear: publishedDate != null &&
          publishedDate.length >= 4
          ? int.tryParse(publishedDate.substring(0, 4))
          : null,

      coverUrl: rawCover?.replaceFirst('http://', 'https://'),

      price: 50.0,
    );
  }


  BookEntity toEntity() {
    return BookEntity(
      key: key,
      title: title,
      authors: authors,
      coverId: coverId,
      firstPublishYear: firstPublishYear,
      coverUrl: coverUrl,
    );
  }

  factory BookModel.fromEntity(BookEntity entity) {
    return BookModel(
      key: entity.key,
      title: entity.title,
      authors: entity.authors,
      coverId: entity.coverId,
      firstPublishYear: entity.firstPublishYear,
      coverUrl: entity.coverUrl,
      price: 50.0,
    );
  }
}
