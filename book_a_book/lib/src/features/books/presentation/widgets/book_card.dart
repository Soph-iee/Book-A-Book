import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../domain/book.dart';
import 'book_cover.dart';
import 'escrow_stat.dart';
import 'location_badge.dart';
import 'owner_rating_row.dart';


class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
    this.ownerLocation,
    this.ownerRating,
    this.width = 250,
  });

  final Book book;
  final VoidCallback onTap;
  final String? ownerLocation;
  final double? ownerRating;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?.w,
      child: Material(
        color: AppColors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: AppColors.cardBorder, width: 1.w),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(Insets.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                BookCover(
                  imageUrl: book.primaryCoverUrl,
                  width: double.infinity,
                  height: 190.h,
                  badge: ownerLocation == null
                      ? null
                      : LocationBadge(label: ownerLocation!),
                ),
                Insets.sm.verticalSpace,
                Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardTitle.copyWith(
                    color: AppColors.brandGreen,
                  ),
                ),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.cardAuthor.copyWith(
                    color: AppColors.inkMuted,
                  ),
                ),
                Insets.sm.verticalSpace,
                OwnerRatingRow(
                  name: book.owner?.name ?? 'Unknown',
                  avatarUrl: book.owner?.avatarUrl,
                  rating: ownerRating,
                ),
                Insets.sm.verticalSpace,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Insets.xs.horizontalSpace,
                    EscrowStat(
                      value: book.maxLendingDays.toString(),
                      label: 'borrow period',
                      accent: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
