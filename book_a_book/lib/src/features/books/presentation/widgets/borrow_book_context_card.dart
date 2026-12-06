import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'book_cover.dart';

class BorrowBookContextCard extends StatelessWidget {
  const BorrowBookContextCard({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          BookCover(
            imageUrl: book.primaryCoverUrl,
            width: 64.w,
            height: 96.h,
            fit: BoxFit.cover,
            borderRadius: AppRadius.smAll,
            placeholderAssetPath:
                'assets/images/explore_popular_americanah.png',
          ),
          Insets.md.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'REQUESTING TO BORROW',
                  style: AppTextStyle.statLabel.copyWith(
                    color: AppColors.outline,
                    letterSpacing: 0.6,
                  ),
                ),
                Insets.xs.verticalSpace,
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardTitle.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardAuthor.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LenderPreferenceCard extends StatelessWidget {
  const LenderPreferenceCard({super.key, required this.owner});

  final BookOwner? owner;

  @override
  Widget build(BuildContext context) {
    final lenderName = owner?.name;
    final message = lenderName == null
        ? 'No collection preference has been provided. Confirm a time with the lender.'
        : 'No collection preference has been provided. Confirm a time with $lenderName.';

    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.onboardingGreen,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 20.w,
            color: AppColors.primary,
          ),
          Insets.md.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lender Preference',
                  style: AppTextStyle.label.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                Insets.xs.verticalSpace,
                Text(
                  message,
                  style: AppTextStyle.body.copyWith(color: AppColors.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
