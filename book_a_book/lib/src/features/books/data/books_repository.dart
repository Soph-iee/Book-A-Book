import 'package:book_a_book/src/core/helper/helpers.dart';
import 'package:book_a_book/src/features/books/domain/book_listing_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/failure.dart';
import '../../../core/supabase/supabase_adapter.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../../core/supabase/tables.dart';
import '../domain/book.dart';
import 'models/book_api_model.dart';

class BooksRepository {
  const BooksRepository(this._db);

  final SupabaseAdapter _db;

  static const String _withOwner =
      '*, owner:${Tables.profile}(id, name, avatar_url, location_text)';

  Future<List<Book>> fetchAvailable({int limit = 20, int offset = 0}) {
    return _db.run(() async {
      final rows = await _db
          .from(Tables.books)
          .select(_withOwner)
          .eq('status', BookStatus.available.dbValue)
          .order('created_at', ascending: false)
          .range(offset, offset + limit - 1);

      return rows.map((row) => BookApiModel.fromMap(row).toDomain()).toList();
    });
  }

  Future<Book> fetchById(int id) {
    return _db.run(() async {
      final row = await _db
          .from(Tables.books)
          .select(_withOwner)
          .eq('id', id)
          .single();

      return BookApiModel.fromMap(row).toDomain();
    });
  }

  Future<List<Book>> fetchByOwner(int ownerId) {
    return _db.run(() async {
      final rows = await _db
          .from(Tables.books)
          .select(_withOwner)
          .eq('owner_id', ownerId)
          .order('created_at', ascending: false);

      return rows.map((row) => BookApiModel.fromMap(row).toDomain()).toList();
    });
  }

  Future<List<String>> fetchAvailableGenres() {
    return _db.run(() async {
      final rows = await _db
          .from(Tables.books)
          .select('genre')
          .eq('status', BookStatus.available.dbValue)
          .not('genre', 'is', null);

      return rows.map((row) => row['genre'] as String).toSet().toList()..sort();
    });
  }

  Future<List<Book>> search(String query, {int limit = 20}) {
    final term = query.trim().replaceAll(',', ' ');
    if (term.isEmpty) return fetchAvailable(limit: limit);

    return _db.run(() async {
      final rows = await _db
          .from(Tables.books)
          .select(_withOwner)
          .or('title.ilike.%$term%,author.ilike.%$term%')
          .limit(limit);

      return rows.map((row) => BookApiModel.fromMap(row).toDomain()).toList();
    });
  }

  Stream<List<BookApiModel>> watchAvailable() {
    return _db
        .stream(Tables.books)
        .eq('status', BookStatus.available.dbValue)
        .order('created_at')
        .map((rows) => rows.map(BookApiModel.fromMap).toList())
        .handleError((Object error) => throw Failure.from(error));
  }

  Future<Book> createListing(
    BookListingDraft draft, {
    required int ownerId,
    String? aiSummary,
    String? whyRead,
    String? genre,
    List<String> tags = const [],
  }) {
    return _db.run(() async {
      final row = await _db
          .from(Tables.books)
          .insert({
            'owner_id': ownerId,
            'title': draft.title.trim(),
            'author': draft.author.trim(),
            'isbn': draft.isbn,
            'cover_image_url': <String>[],
            'condition': draft.condition.dbValue,
            'status': BookStatus.available.dbValue,
            'publication_year': draft.publicationYear,
            'description': draft.description,
            'reader_note': draft.readerNote,
            'available_from': dateOnly(draft.availableFrom),
            'available_until': dateOnly(draft.availableUntil),
            'max_lending_days': draft.maxLendingDays,
            'meetup_area': draft.meetupArea,
            'ai_summary': aiSummary,
            'why_read': whyRead,
            'genre': genre,
            'tags': tags,
          })
          .select(_withOwner)
          .single();
      return BookApiModel.fromMap(row).toDomain();
    });
  }

  Future<Book> create(Book book) {
    return _db.run(() async {
      final row = await _db
          .from(Tables.books)
          .insert(book.toInsert())
          .select(_withOwner)
          .single();

      return BookApiModel.fromMap(row).toDomain();
    });
  }

  Future<Book> update(int id, Map<String, dynamic> changes) {
    return _db.run(() async {
      final row = await _db
          .from(Tables.books)
          .update(changes)
          .eq('id', id)
          .select(_withOwner)
          .single();

      return BookApiModel.fromMap(row).toDomain();
    });
  }

  Future<void> delete(int id) {
    return _db.run(() async {
      await _db.from(Tables.books).delete().eq('id', id);
    });
  }

  Future<void> borrow(int bookId) {
    return _db.rpc<void>(Rpcs.borrowBook, params: {'p_book_id': bookId});
  }
}

final booksRepositoryProvider = Provider<BooksRepository>((ref) {
  return BooksRepository(ref.watch(supabaseAdapterProvider));
});
