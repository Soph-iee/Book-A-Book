import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:book_a_book/src/features/books/presentation/widgets/owner_rating_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class OwnerCard extends StatelessWidget {
  const OwnerCard({required this.owner, super.key});

  final BookOwner owner;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.2),
        ),
        borderRadius: AppRadius.mdAll,
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.04),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OwnerRatingRow(
                  name: owner.name,
                  avatarUrl: owner.avatarUrl,
                  rating: null,
                  avatarSize: 48,
                ),
                if (owner.locationText?.isNotEmpty == true) ...[
                  Insets.xs.verticalSpace,
                  Padding(
                    padding: EdgeInsets.only(left: 56.w),
                    child: Text(
                      owner.locationText!,
                      style: AppTextStyle.statLabel.copyWith(
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Insets.sm.horizontalSpace,
          IconButton(
            tooltip: 'Message lender',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Messaging is not wired up yet.')),
            ),
            icon: SvgPicture.asset(
              'assets/svg/borrow_message.svg',
              fit: BoxFit.contain,
            ),
            style: IconButton.styleFrom(
              side: BorderSide(color: AppColors.primary.withValues(alpha: 0.3)),
              shape: const CircleBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
