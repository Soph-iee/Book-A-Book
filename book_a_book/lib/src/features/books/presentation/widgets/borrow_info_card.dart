import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class BorrowInfoCard extends StatelessWidget {
  const BorrowInfoCard({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final available = book.isAvailable;

    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.onboardingGreen.withValues(alpha: 0.3),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
        borderRadius: AppRadius.mdAll,
      ),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/svg/borrow_book.svg',
                fit: BoxFit.contain,
              ),
              Insets.sm.horizontalSpace,
              Expanded(
                child: Text(
                  available ? 'AVAILABLE TO BORROW' : book.status.label,
                  style: AppTextStyle.label.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (available)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.sm,
                    vertical: Insets.xs / 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    'BORROW FREE',
                    style: AppTextStyle.statLabel.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          Insets.md.verticalSpace,
          Divider(
            height: 1.h,
            color: AppColors.outlineVariant.withValues(alpha: 0.2),
          ),
          Insets.sm.verticalSpace,
          _InfoRow(
            label: 'Max Loan Period',
            value: book.maxLendingDays.toString(),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.statLabel.copyWith(color: AppColors.inkMuted),
          ),
        ),
        Insets.sm.horizontalSpace,
        Text(
          value,
          style: AppTextStyle.statLabel.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
