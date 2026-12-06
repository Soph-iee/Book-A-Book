import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/router_enum.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/buttons.dart';

class BorrowBar extends StatelessWidget {
  const BorrowBar({super.key, this.book});

  final Book? book;

  (String label, bool enabled) get _cta => switch (book!.status) {
    BookStatus.available => ('Request to borrow', true),
    BookStatus.requested => ('Requested', false),
    BookStatus.borrowed => ('Currently borrowed', false),
  };

  @override
  Widget build(BuildContext context) {
    if (book == null) return const SizedBox.shrink();

    final (label, enabled) = _cta;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.cardBorder, width: 1.w),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Insets.md),
          child: PrimaryButton(
            label: label,
            expand: true,
            onPressed: enabled
                ? () => context.pushNamed(
                    AppRoute.borrowDates.name,
                    pathParameters: {'id': book!.id.toString()},
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
