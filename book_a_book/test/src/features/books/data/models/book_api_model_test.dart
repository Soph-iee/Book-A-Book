import 'package:book_a_book/src/features/books/data/models/book_api_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('maps listing fields from a Supabase row into the domain book', () {
    final book = BookApiModel.fromMap({
      'id': 7,
      'owner_id': 1,
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'publication_year': 2018,
      'description': 'A book about habits.',
      'reader_note': 'Pages are clean.',
      'available_from': '2026-12-02',
      'available_until': '2027-01-02',
      'max_lending_days': 14,
      'meetup_area': 'Yaba, Lagos',
    }).toDomain();

    expect(book.publicationYear, 2018);
    expect(book.description, 'A book about habits.');
    expect(book.readerNote, 'Pages are clean.');
    expect(book.availableFrom, DateTime(2026, 12, 2));
    expect(book.availableUntil, DateTime(2027, 1, 2));
    expect(book.maxLendingDays, 14);
    expect(book.meetupArea, 'Yaba, Lagos');
  });
}
