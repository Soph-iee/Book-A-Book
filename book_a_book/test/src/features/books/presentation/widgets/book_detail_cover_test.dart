import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/book_detail_body.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/book_detail_cover.dart';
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
  );

  testWidgets('uses an existing local cover when backend imagery is missing', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (context, _) => MaterialApp(
          home: Scaffold(body: BookDetailCover(book: book)),
        ),
      ),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<AssetImage>());
    expect(
      (image.image as AssetImage).assetName,
      'assets/images/explore_popular_americanah.png',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders the complete borrow detail without remote assets', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (context, _) => MaterialApp(
          home: Scaffold(body: BookDetailBody(book: book)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Project Hail Mary'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byTooltip('Save book'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
