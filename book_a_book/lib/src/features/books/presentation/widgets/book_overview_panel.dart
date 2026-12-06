import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'borrow_info_card.dart';
import 'owner_card.dart';
import 'prose_section.dart';

class BookOverviewPanel extends StatelessWidget {
  const BookOverviewPanel({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (book.aiSummary?.isNotEmpty == true) ...[
          ProseSection(
            heading: 'About this book',
            body: book.aiSummary!,
            aiGenerated: true,
          ),
          Insets.lg.verticalSpace,
        ],
        if (book.whyRead?.isNotEmpty == true) ...[
          ProseSection(heading: 'Why read it', body: book.whyRead!),
          Insets.lg.verticalSpace,
        ],
        if (book.owner != null) ...[
          Text(
            'Meet the Lender',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Insets.md.verticalSpace,
          OwnerCard(owner: book.owner!),
          Insets.lg.verticalSpace,
        ],
        BorrowInfoCard(book: book),
        Insets.lg.verticalSpace,
        Center(
          child: TextButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Reporting listings is not wired up yet.'),
              ),
            ),
            icon: SvgPicture.asset(
              'assets/svg/borrow_report.svg',
              fit: BoxFit.contain,
            ),
            label: Text(
              'Report this listing',
              style: AppTextStyle.statLabel.copyWith(color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}
