import 'package:book_a_book/src/features/books/domain/book.dart';

class BookListingDraft {
  const BookListingDraft({
    required this.title,
    required this.author,
    required this.condition,
    required this.maxLendingDays,
    this.isbn,
    this.publicationYear,
    this.description,
    this.readerNote,
    this.availableFrom,
    this.availableUntil,
    this.meetupArea,
  });

  final String title;
  final String author;
  final BookCondition condition;
  final int maxLendingDays;
  final String? isbn;
  final int? publicationYear;
  final String? description;
  final String? readerNote;
  final DateTime? availableFrom;
  final DateTime? availableUntil;
  final String? meetupArea;
}
