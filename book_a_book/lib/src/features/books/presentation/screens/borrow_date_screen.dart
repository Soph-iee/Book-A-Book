import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/view_models/books_view_model.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/borrow_date_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/async_value_view.dart';

class BorrowDateScreen extends ConsumerWidget {
  const BorrowDateScreen({super.key, required this.bookId});

  final int bookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncBook = ref.watch(bookByIdProvider(bookId));

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _BorrowDateHeader(),
            Expanded(
              child: AsyncValueView<Book>(
                value: asyncBook,
                onRetry: () => ref.invalidate(bookByIdProvider(bookId)),
                builder: (book) => BorrowDateContent(
                  book: book,
                  onContinue: (selection) {
                    context.pushNamed(
                      AppRoute.borrowConfidence.name,
                      pathParameters: {'id': bookId.toString()},
                      extra: selection,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BorrowDateHeader extends StatelessWidget {
  const _BorrowDateHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      child: Row(
        children: [
          _HeaderButton(
            tooltip: 'Back',
            assetPath: 'assets/svg/borrow_back.svg',
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRoute.books.path);
              }
            },
          ),
          Expanded(
            child: Text(
              'BookaBook',
              textAlign: TextAlign.center,
              style: AppTextStyle.wordmark.copyWith(color: AppColors.primary),
            ),
          ),
          _HeaderButton(
            tooltip: 'Share',
            assetPath: 'assets/svg/borrow_share.svg',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Sharing is not wired up yet.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.tooltip,
    required this.assetPath,
    required this.onPressed,
  });

  final String tooltip;
  final String assetPath;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40.w,
      height: 40.w,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.surfaceContainerLow,
          shape: const CircleBorder(),
        ),
        icon: SvgPicture.asset(assetPath, width: 18.w, height: 18.w),
      ),
    );
  }
}
