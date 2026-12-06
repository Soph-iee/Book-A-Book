import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_confidence_content.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_date_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color.dart';
import '../../../../core/widgets/async_value_view.dart';

class BorrowConfidenceScreen extends ConsumerWidget {
  const BorrowConfidenceScreen({
    super.key,
    required this.bookId,
    this.selection,
  });

  final int bookId;
  final BorrowDateSelection? selection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncBook = ref.watch(bookByIdProvider(bookId));

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: AsyncValueView<Book>(
          value: asyncBook,
          onRetry: () => ref.invalidate(bookByIdProvider(bookId)),
          builder: (book) => BorrowConfidenceContent(
            book: book,
            selection: selection,
          ),
        ),
      ),
    );
  }
}
