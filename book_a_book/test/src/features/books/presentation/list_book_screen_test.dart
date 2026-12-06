import 'package:book_a_book/src/features/books/data/models/book_metadata_repository.dart';
import 'package:book_a_book/src/features/books/presentation/screens/list_book_screen.dart';
import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/domain/book_listing_draft.dart';
import 'package:book_a_book/src/features/books/data/books_repository.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:book_a_book/src/features/home/presentation/widgets/home_bottom_nav.dart';
import 'package:book_a_book/src/features/profile/data/profile_repository.dart';
import 'package:book_a_book/src/features/profile/domain/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget wrap(Widget child) => ProviderScope(
    child: ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      builder: (context, _) => MaterialApp(home: child),
    ),
  );

  testWidgets('manual listing details advance through all five steps', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(wrap(const ListBookScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Share a book from your shelf.'), findsOneWidget);

    await tester.tap(find.text('Add book manually'));
    await tester.pump();
    await tester.tap(find.text('Find my book'));
    await tester.pumpAndSettle();
    expect(find.text('Publication Year (Optional)'), findsOneWidget);

    final titleField = find.byKey(const ValueKey('Title'));
    await tester.ensureVisible(titleField);
    await tester.enterText(titleField, 'The Long Way to a Small, Angry Planet');
    final authorField = find.byKey(const ValueKey('Author'));
    await tester.ensureVisible(authorField);
    await tester.enterText(authorField, 'Becky Chambers');

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Show readers the book’s condition.'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Set your lending preferences.'), findsOneWidget);
    expect(find.text('Security Deposit'), findsNothing);

    await tester.tap(find.text('Preview listing'));
    await tester.pumpAndSettle();
    expect(find.text('Ready to share this book?'), findsOneWidget);
    expect(find.text('The Long Way to a Small, Angry Planet'), findsOneWidget);
    expect(find.textContaining('Deposit:'), findsNothing);
  });

  testWidgets('publishing saves the listing with the current profile id', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final booksRepository = _FakeBooksRepository();
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const ListBookScreen()),
        GoRoute(
          path: AppRoute.books.path,
          builder: (context, state) =>
              const Scaffold(body: Text('Books destination')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          booksRepositoryProvider.overrideWithValue(booksRepository),
          profileRepositoryProvider.overrideWithValue(_FakeProfileRepository()),
          bookMetadataRepositoryProvider.overrideWithValue(
            const _FailingBookMetadataRepository(),
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          minTextAdapt: true,
          builder: (context, _) => MaterialApp.router(routerConfig: router),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add book manually'));
    await tester.pump();
    await tester.tap(find.text('Find my book'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('Title')),
      'The Long Way to a Small, Angry Planet',
    );
    await tester.enterText(
      find.byKey(const ValueKey('Author')),
      'Becky Chambers',
    );
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preview listing'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Publish listing'));
    await tester.pumpAndSettle();

    expect(find.text('Books destination'), findsOneWidget);
    expect(booksRepository.ownerId, 42);
    expect(
      booksRepository.createdDraft?.title,
      'The Long Way to a Small, Angry Planet',
    );
    expect(booksRepository.createdDraft?.description, isNull);
  });

  testWidgets('search result selection shows the book details screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const book = Book(
      id: 1,
      ownerId: 1,
      title: 'Stay with Me',
      author: 'Ayobami Adebayo',
      isbn: '9781616207304',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bookSearchProvider(
            'Stay with',
          ).overrideWith((ref) async => const [book]),
        ],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          minTextAdapt: true,
          builder: (context, _) => const MaterialApp(home: ListBookScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byType(TextField),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(find.byType(TextField).first, 'Stay with');
    await tester.tap(find.text('Find my book'));
    await tester.pumpAndSettle();
    expect(find.text('Stay with Me'), findsOneWidget);

    await tester.tap(find.text('Stay with Me'));
    await tester.pumpAndSettle();

    expect(find.text('SELECTED BOOK'), findsOneWidget);
    expect(find.text('Upload Cover'), findsOneWidget);
    expect(find.text('JPEG or PNG, max 2MB'), findsOneWidget);
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('Title')))
          .controller
          ?.text,
      'Stay with Me',
    );
    await tester.scrollUntilVisible(
      find.text('Continue'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('center List action invokes its callback', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var tapped = false;

    await tester.pumpWidget(
      wrap(
        Scaffold(
          bottomNavigationBar: HomeBottomNav(
            currentIndex: 0,
            onTap: (_) {},
            onListTap: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell).at(2));
    expect(tapped, isTrue);
  });
}

class _FakeBooksRepository implements BooksRepository {
  int? ownerId;
  BookListingDraft? createdDraft;

  @override
  Future<List<Book>> fetchAvailable({int limit = 20, int offset = 0}) async =>
      [];

  @override
  Future<Book> createListing(
    BookListingDraft draft, {
    required int ownerId,
    String? aiSummary,
    String? whyRead,
    String? genre,
    List<String> tags = const [],
  }) async {
    this.ownerId = ownerId;
    createdDraft = draft;
    return Book(
      id: 1,
      ownerId: ownerId,
      title: draft.title,
      author: draft.author,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeProfileRepository implements ProfileRepository {
  @override
  Future<Profile?> ensureCurrent() async =>
      const Profile(id: 42, name: 'Test Owner');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingBookMetadataRepository implements BookMetadataRepository {
  const _FailingBookMetadataRepository();

  @override
  Future<BookMetadata> generate({
    required String title,
    required String author,
    String? isbn,
    String? description,
  }) async {
    throw Exception('AI unavailable');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
