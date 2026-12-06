import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'condition_checklist_card.dart';
import 'condition_lender_note_card.dart';
import 'condition_photo_gallery.dart';

const _placeholderConditionPhotos = <ConditionPhoto>[
  ConditionPhoto(
    label: 'Front Cover',
    placeholderAssetPath: '',
  ),
  ConditionPhoto(
    label: 'Spine',
    placeholderAssetPath: '',
  ),
  ConditionPhoto(
    label: 'Back Cover',
    placeholderAssetPath: '',
  ),
  ConditionPhoto(
    label: 'Interior Pages',
    placeholderAssetPath: '',
  ),
];

const _placeholderChecklistItems = <String>[
  'No torn pages',
  'No water damage',
  'Original cover intact',
];

class BookConditionPanel extends StatelessWidget {
  const BookConditionPanel({
    super.key,
    required this.book,
    required this.onBackToOverview,
    this.photos = _placeholderConditionPhotos,
    this.lenderNote = 'Minor wear on the lower spine. No marked pages.',
    this.checklistItems = _placeholderChecklistItems,
  });

  final Book book;
  final VoidCallback onBackToOverview;
  final List<ConditionPhoto> photos;
  final String lenderNote;
  final List<String> checklistItems;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Condition you can trust',
          textAlign: TextAlign.center,
          style: AppTextStyle.heroTitle.copyWith(color: AppColors.primary),
        ),
        Insets.sm.verticalSpace,
        Text(
          'These photos help both readers agree on the book\'s condition '
          'before and after borrowing.',
          textAlign: TextAlign.center,
          style: AppTextStyle.body.copyWith(color: AppColors.onSurfaceVariant),
        ),
        Insets.lg.verticalSpace,
        ConditionPhotoGallery(photos: photos),
        Insets.lg.verticalSpace,
        ConditionLenderNoteCard(note: lenderNote, owner: book.owner),
        Insets.md.verticalSpace,
        ConditionChecklistCard(items: checklistItems),
        Insets.lg.verticalSpace,
        Center(
          child: OutlinedButton.icon(
            onPressed: onBackToOverview,
            icon: Icon(Icons.arrow_back_rounded, size: 18.w),
            label: Text(
              'Back to overview',
              style: AppTextStyle.label.copyWith(color: AppColors.primary),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: BorderSide(color: AppColors.outlineVariant),
              shape: const StadiumBorder(),
              padding: EdgeInsets.symmetric(
                horizontal: Insets.reg,
                vertical: 12.h,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
