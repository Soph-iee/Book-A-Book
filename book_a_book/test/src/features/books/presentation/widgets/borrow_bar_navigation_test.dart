import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/screens/borrow_confidence_screen.dart';
import 'package:book_a_book/src/features/books/presentation/screens/borrow_date_screen.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_bar.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_date_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  const book = Book(
    id: 42,
    ownerId: 7,
    title: 'Things Fall Apart',
    author: 'Chinua Achebe',
  );

  testWidgets('Request to borrow opens the date selection route', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = GoRouter(
      initialLocation: '/detail',
      routes: [
        GoRoute(
          path: '/detail',
          builder: (_, _) => const Scaffold(
            body: Text('Book detail'),
            bottomNavigationBar: BorrowBar(book: book),
          ),
        ),
        GoRoute(
          path: AppRoute.borrowDates.path,
          name: AppRoute.borrowDates.name,
          builder: (_, state) =>
              BorrowDateScreen(bookId: int.parse(state.pathParameters['id']!)),
        ),
        GoRoute(
          path: AppRoute.borrowConfidence.path,
          name: AppRoute.borrowConfidence.name,
          builder: (_, state) => BorrowConfidenceScreen(
            bookId: int.parse(state.pathParameters['id']!),
            selection: state.extra is BorrowDateSelection
                ? state.extra as BorrowDateSelection
                : null,
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [bookByIdProvider(42).overrideWith((ref) async => book)],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          minTextAdapt: true,
          builder: (context, _) => MaterialApp.router(routerConfig: router),
        ),
      ),
    );

    await tester.tap(find.text('Request to borrow'));
    await tester.pumpAndSettle();

    expect(find.text('When do you want to read it?'), findsOneWidget);
    expect(find.text('Things Fall Apart'), findsOneWidget);
    expect(find.text('12 days selected'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'date selection screen');

    final continueButton = find.text('Continue with these dates');
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pumpAndSettle();

    expect(find.text('Borrow with confidence'), findsOneWidget);
    expect(find.text('How it works'), findsOneWidget);
    expect(find.text('Deposit Breakdown'), findsNothing);
    expect(find.textContaining('deposit'), findsNothing);
    expect(find.text('Meet in busy public places.'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'confidence screen');

    final requestButton = find.text('Request this book');
    await tester.ensureVisible(requestButton);
    await tester.tap(requestButton);
    await tester.pump();

    expect(
      find.textContaining('Request for Things Fall Apart was not submitted'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull, reason: 'request feedback');
  });
}
