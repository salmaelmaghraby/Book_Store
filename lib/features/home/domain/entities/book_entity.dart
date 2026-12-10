
class BookEntity {
  final String key;
  final String title;
  final List<String> authors;
  final int? coverId;
  final int? firstPublishYear;
  final String? coverUrl;

  const BookEntity({
    required this.key,
    required this.title,
    required this.authors,
    this.coverId,
    this.firstPublishYear,
    this.coverUrl,
  });
}
