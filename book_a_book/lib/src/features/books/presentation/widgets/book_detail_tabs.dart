import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'book_condition_panel.dart';
import 'book_lender_panel.dart';
import 'book_overview_panel.dart';

class BookDetailTabs extends StatefulWidget {
  const BookDetailTabs({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailTabs> createState() => _BookDetailTabsState();
}

class _BookDetailTabsState extends State<BookDetailTabs> {
  int _selectedIndex = 0;

  static const _labels = ['Overview', 'Condition', 'Lender'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var index = 0; index < _labels.length; index++)
              _DetailTab(
                label: _labels[index],
                selected: _selectedIndex == index,
                horizontalPadding: index == 0 ? Insets.sm : Insets.md,
                onTap: () => setState(() => _selectedIndex = index),
              ),
          ],
        ),
        Container(
          width: double.infinity,
          height: 1.h,
          color: AppColors.outlineVariant.withValues(alpha: 0.2),
        ),
        Insets.md.verticalSpace,
        switch (_selectedIndex) {
          0 => BookOverviewPanel(book: widget.book),
          1 => BookConditionPanel(
            book: widget.book,
            onBackToOverview: () => setState(() => _selectedIndex = 0),
          ),
          _ => BookLenderPanel(owner: widget.book.owner),
        },
      ],
    );
  }
}

class _DetailTab extends StatelessWidget {
  const _DetailTab({
    required this.label,
    required this.selected,
    required this.horizontalPadding,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final double horizontalPadding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        key: ValueKey('detail-tab-$label'),
        onTap: onTap,
        child: Center(
          child: IntrinsicWidth(
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                0,
                horizontalPadding,
                Insets.sm,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? AppColors.primary : Colors.transparent,
                    width: selected ? 2.w : 0,
                  ),
                ),
              ),
              child: Text(
                label,
                style: AppTextStyle.label.copyWith(
                  color: selected
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
