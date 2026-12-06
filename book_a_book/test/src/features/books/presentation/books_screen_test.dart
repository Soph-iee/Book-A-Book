import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/screens/books_screen.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget app(Widget child) => ScreenUtilInit(
    designSize: const Size(393, 852),
    minTextAdapt: true,
    builder: (context, _) => MaterialApp(home: child),
  );

  testWidgets('Explore shows lending, buying, and discovery sections', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(ProviderScope(child: app(const BooksScreen())));
    await tester.pumpAndSettle();

    expect(find.text('Explore').first, findsOneWidget);
    expect(find.text('Community Exchange'), findsOneWidget);
    expect(find.text('Find Lenders'), findsOneWidget);
    expect(find.text('New Arrivals'), findsOneWidget);
    expect(find.text('Curated Collections'), findsOneWidget);
    expect(find.text('Popular with Readers'), findsOneWidget);
    expect(find.text('Buy Books'), findsOneWidget);
    expect(find.text('Preview only · checkout coming soon'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('buy-books-preview')));
    await tester.pump();
    expect(
      find.text('Purchasing is not connected yet. This is a preview.'),
      findsOneWidget,
    );
  });

  testWidgets('Find Lenders opens the live lending catalog', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          booksViewModelProvider.overrideWith(_EmptyBooksViewModel.new),
        ],
        child: app(const BooksScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('find-lenders-button')));
    await tester.pumpAndSettle();

    expect(find.text('Browse books available to borrow'), findsOneWidget);
    expect(find.text('No books available right now.'), findsOneWidget);
  });

  testWidgets('search submits to the existing book search provider', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const book = Book(
      id: 7,
      ownerId: 2,
      title: 'Americanah',
      author: 'Chimamanda Ngozi Adichie',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bookSearchProvider(
            'Americanah',
          ).overrideWith((ref) async => const [book]),
        ],
        child: app(const BooksScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('explore-search-field')),
      'Americanah',
    );
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(find.text('Browse books available to borrow'), findsOneWidget);
    expect(find.text('Americanah').last, findsOneWidget);
    expect(find.text('Chimamanda Ngozi Adichie'), findsOneWidget);
  });
}

class _EmptyBooksViewModel extends BooksViewModel {
  @override
  Future<List<Book>> build() async => const [];
}
