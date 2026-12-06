import 'package:book_a_book/src/features/books/domain/book_listing_draft.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/books_repository.dart';
import '../../domain/book.dart';

class BooksViewModel extends AsyncNotifier<List<Book>> {
  @override
  Future<List<Book>> build() {
    return ref.watch(booksRepositoryProvider).fetchAvailable();
  }

  BooksRepository get _repository => ref.read(booksRepositoryProvider);

  Future<void> refresh() async {
    state = await AsyncValue.guard(_repository.fetchAvailable);
  }

  Future<Book> createListing(
    BookListingDraft draft, {
    required int ownerId,
    String? aiSummary,
    String? whyRead,
    String? genre,
    List<String> tags = const [],
  }) {
    return _repository.createListing(
      draft,
      ownerId: ownerId,
      aiSummary: aiSummary,
      whyRead: whyRead,
      genre: genre,
      tags: tags,
    );
  }

  Future<void> borrow(int bookId) async {
    state = await AsyncValue.guard(() async {
      await _repository.borrow(bookId);
      return _repository.fetchAvailable();
    });
  }

  Future<void> delete(int bookId) async {
    final previous = state.value ?? const <Book>[];
    state = AsyncValue.data(
      previous.where((book) => book.id != bookId).toList(),
    );

    state = await AsyncValue.guard(() async {
      await _repository.delete(bookId);
      return _repository.fetchAvailable();
    });
  }
}

final booksViewModelProvider =
    AsyncNotifierProvider<BooksViewModel, List<Book>>(BooksViewModel.new);
final bookSearchProvider = FutureProvider.autoDispose
    .family<List<Book>, String>((ref, query) {
      return ref.watch(booksRepositoryProvider).search(query);
    });

final bookByIdProvider = FutureProvider.autoDispose.family<Book, int>((
  ref,
  id,
) {
  return ref.watch(booksRepositoryProvider).fetchById(id);
});

final availableGenresProvider = FutureProvider.autoDispose<List<String>>((ref) {
  return ref.watch(booksRepositoryProvider).fetchAvailableGenres();
});
