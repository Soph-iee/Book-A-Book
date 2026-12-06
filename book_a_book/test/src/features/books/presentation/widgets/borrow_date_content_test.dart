import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_date_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  const book = Book(
    id: 1,
    ownerId: 2,
    title: 'Things Fall Apart',
    author: 'Chinua Achebe',
    owner: BookOwner(id: 2, name: 'Amara O.'),
  );

  Widget wrap(Widget child) => ScreenUtilInit(
    designSize: const Size(393, 852),
    minTextAdapt: true,
    builder: (context, _) => MaterialApp(home: Scaffold(body: child)),
  );

  testWidgets('updates the date range and collection time', (tester) async {
    BorrowDateSelection? selection;
    await tester.pumpWidget(
      wrap(
        BorrowDateContent(
          book: book,
          initialDate: DateTime(2026, 6, 10),
          onContinue: (value) => selection = value,
        ),
      ),
    );

    expect(find.text('12 days selected'), findsOneWidget);
    expect(find.text('10 June - 22 June'), findsOneWidget);

    final startDate = find.byKey(const ValueKey('borrow-date-2026-06-15'));
    await tester.ensureVisible(startDate);
    await tester.tap(startDate);
    await tester.pump();

    final returnDate = find.byKey(const ValueKey('borrow-date-2026-06-20'));
    await tester.ensureVisible(returnDate);
    await tester.tap(returnDate);
    await tester.pump();

    expect(find.text('5 days selected'), findsOneWidget);
    expect(find.text('15 June - 20 June'), findsOneWidget);

    final laterTime = find.byKey(const ValueKey('collection-time-18:00'));
    await tester.ensureVisible(laterTime);
    await tester.tap(laterTime);
    await tester.pump();

    final continueButton = find.text('Continue with these dates');
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pump();

    expect(selection, isNotNull);
    expect(selection!.startDate, DateTime(2026, 6, 15));
    expect(selection!.returnDate, DateTime(2026, 6, 20));
    expect(selection!.collectionTime, '18:00');
  });
}
