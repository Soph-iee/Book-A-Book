import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'owner_rating_row.dart';

class ConditionLenderNoteCard extends StatelessWidget {
  const ConditionLenderNoteCard({
    super.key,
    required this.note,
    required this.owner,
  });

  final String note;
  final BookOwner? owner;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.notes_outlined, size: 20.w, color: AppColors.primary),
              Insets.sm.horizontalSpace,
              Text(
                'Lender Notes',
                style: AppTextStyle.cardTitle.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          Insets.md.verticalSpace,
          Container(
            padding: EdgeInsets.only(left: Insets.md),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.primary, width: 2.w),
              ),
            ),
            child: Text(
              note,
              style: AppTextStyle.body.copyWith(
                color: AppColors.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          if (owner != null) ...[
            Insets.md.verticalSpace,
            OwnerRatingRow(
              name: owner!.name,
              avatarUrl: owner!.avatarUrl,
              avatarSize: 36,
            ),
          ],
        ],
      ),
    );
  }
}
