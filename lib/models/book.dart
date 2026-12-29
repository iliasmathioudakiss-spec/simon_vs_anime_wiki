class Book {
  const Book({
    required this.id,
    required this.title,
    required this.coverAsset,
    required this.description,
    required this.authors,
    required this.status,
  });

  final String id;
  final String title;
  final String coverAsset;
  final String description;
  final String authors;
  final String status;
}
