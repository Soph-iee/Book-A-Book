import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import 'list_book_condition_chip.dart';
import 'list_book_labeled_input.dart';
import 'list_book_photo_slot.dart';
import 'list_book_segment_progress.dart';
import 'list_book_styles.dart';

class ListBookStepThree extends StatelessWidget {
  const ListBookStepThree({
    super.key,
    required this.condition,
    required this.descriptionController,
    required this.descriptionDecoration,
    required this.onConditionChanged,
    required this.onPhotoUpload,
  });

  final BookCondition condition;
  final TextEditingController descriptionController;
  final InputDecoration descriptionDecoration;
  final ValueChanged<BookCondition> onConditionChanged;
  final VoidCallback onPhotoUpload;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(Insets.reg, 8.h, Insets.reg, Insets.lg),
      children: [
        const ListBookSegmentProgress(step: 3),
        SizedBox(height: 28.h),
        Text(
          'Show readers the book’s condition.',
          style: listBookSerif(
            28,
            FontWeight.w700,
            color: ListBookColors.ink,
            height: 1.22,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'Clear photos help both readers agree on the book’s state before '
          'borrowing.',
          style: listBookSans(
            16,
            FontWeight.w400,
            color: ListBookColors.muted,
            height: 1.5,
          ),
        ),
        SizedBox(height: 22.h),
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.75,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ListBookPhotoSlot(
              title: 'Front cover',
              icon: 'assets/svg/list_flow_step3_imgContainer5.svg',
              onTap: onPhotoUpload,
            ),
            ListBookPhotoSlot(
              title: 'Spine',
              image: 'assets/images/list_flow_step3_spine.jpeg',
              filled: true,
              onTap: onPhotoUpload,
            ),
            ListBookPhotoSlot(
              title: 'Back cover',
              icon: 'assets/svg/list_flow_step3_imgContainer6.svg',
              onTap: onPhotoUpload,
            ),
            ListBookPhotoSlot(
              title: 'Wear/Marks',
              icon: 'assets/svg/list_flow_step3_imgContainer7.svg',
              onTap: onPhotoUpload,
            ),
          ],
        ),
        SizedBox(height: 24.h),
        Text(
          'OVERALL CONDITION',
          style: listBookSans(
            12,
            FontWeight.w700,
            color: ListBookColors.ink,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: BookCondition.values
              .map(
                (value) => ListBookConditionChip(
                  condition: value,
                  selected: condition == value,
                  onSelected: onConditionChanged,
                ),
              )
              .toList(),
        ),
        SizedBox(height: 22.h),
        ListBookLabeledInput(
          label: 'Brief description',
          controller: descriptionController,
          decoration: descriptionDecoration,
          maxLines: 3,
        ),
      ],
    );
  }
}
