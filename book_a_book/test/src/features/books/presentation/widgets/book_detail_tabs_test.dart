import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/book_detail_tabs.dart';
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
    title: 'Project Hail Mary',
    author: 'Andy Weir',
    condition: BookCondition.fair,
    aiSummary: 'A story about a mission in space.',
    owner: BookOwner(
      id: 2,
      name: 'Damilola Soyinka',
      locationText: 'Yaba, Lagos',
    ),
  );

  Widget wrap(Widget child) => ScreenUtilInit(
    designSize: const Size(393, 852),
    minTextAdapt: true,
    builder: (context, _) => MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );

  testWidgets('shows the overview panel by default', (tester) async {
    await tester.pumpWidget(wrap(const BookDetailTabs(book: book)));

    expect(find.text('A story about a mission in space.'), findsOneWidget);
    expect(find.text('Meet the Lender'), findsOneWidget);
  });

  testWidgets('switches to condition and lender details', (tester) async {
    await tester.pumpWidget(wrap(const BookDetailTabs(book: book)));

    await tester.tap(find.byKey(const ValueKey('detail-tab-Condition')));
    await tester.pump();
    expect(find.text('Condition you can trust'), findsOneWidget);
    expect(find.text('No torn pages'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('detail-tab-Lender')));
    await tester.pump();
    expect(find.text('Damilola Soyinka'), findsOneWidget);
    expect(find.text('Yaba, Lagos'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('detail-tab-Condition')));
    await tester.pump();
    await tester.ensureVisible(find.text('Back to overview'));
    await tester.tap(find.text('Back to overview'));
    await tester.pump();
    expect(find.text('A story about a mission in space.'), findsOneWidget);
  });
}
