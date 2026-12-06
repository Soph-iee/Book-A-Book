import 'package:book_a_book/src/core/supabase/supabase_adapter.dart';
import 'package:book_a_book/src/core/supabase/supabase_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookMetadata {
  const BookMetadata({
    this.aiSummary,
    this.whyRead,
    this.genre,
    this.tags = const [],
  });

  final String? aiSummary;
  final String? whyRead;
  final String? genre;
  final List<String> tags;

  factory BookMetadata.fromJson(Map<String, dynamic> data) => BookMetadata(
    aiSummary: data['ai_summary'] as String?,
    whyRead: data['why_read'] as String?,
    genre: data['genre'] as String?,
    tags: (data['tags'] as List<dynamic>?)?.cast<String>() ?? [],
  );
}

class BookMetadataRepository {
  const BookMetadataRepository(this._db);

  final SupabaseAdapter _db;

  Future<BookMetadata> generate({
    required String title,
    required String author,
    String? isbn,
    String? description,
  }) async {
    final response = await _db.invokeFunction(
      'book-metadata',
      body: {
        'title': title,
        'author': author,
        'isbn': isbn,
        'description': description,
      },
    );
    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected book metadata response.');
    }
    return BookMetadata.fromJson(Map<String, dynamic>.from(data));
  }
}


final bookMetadataRepositoryProvider = Provider<BookMetadataRepository>(
  (ref) => BookMetadataRepository(ref.watch(supabaseAdapterProvider)),
);
