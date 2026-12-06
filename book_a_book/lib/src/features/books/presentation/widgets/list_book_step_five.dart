import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import 'list_book_cover_image.dart';
import 'list_book_label_progress.dart';
import 'list_book_preview_tag.dart';
import 'list_book_styles.dart';

class ListBookStepFive extends StatelessWidget {
  const ListBookStepFive({
    super.key,
    required this.selectedBook,
    required this.titleController,
    required this.authorController,
    required this.condition,
    required this.locationController,
  });

  final Book? selectedBook;
  final TextEditingController titleController;
  final TextEditingController authorController;
  final BookCondition condition;
  final TextEditingController locationController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(Insets.reg, 8.h, Insets.reg, Insets.lg),
      children: [
        const ListBookLabelProgress(step: 5, label: 'Preview'),
        SizedBox(height: 26.h),
        Text(
          'Ready to share this book?',
          style: listBookSerif(
            28,
            FontWeight.w600,
            color: ListBookColors.ink,
            height: 1.2,
          ),
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: ListBookColors.border.withValues(alpha: 0.5),
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListBookCoverImage(
                    imageUrl: selectedBook?.primaryCoverUrl,
                    width: 82.w,
                    height: 112.h,
                    fallback: 'assets/images/list_flow_step5_book_cover.jpeg',
                  ),
                  SizedBox(width: 18.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titleController.text.isEmpty
                              ? 'Your book title'
                              : titleController.text,
                          style: listBookSerif(
                            21,
                            FontWeight.w700,
                            color: ListBookColors.ink,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'by ${authorController.text.isEmpty ? 'Author' : authorController.text}',
                          style: listBookSans(
                            14,
                            FontWeight.w400,
                            color: ListBookColors.muted,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        ListBookPreviewTag(
                          icon: Icons.star_rounded,
                          label: '${condition.label} Condition',
                        ),
                        SizedBox(height: 6.h),
                        ListBookPreviewTag(
                          icon: Icons.location_on_outlined,
                          label: locationController.text,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 22.h),
              const Divider(color: Color(0xFFE5EAE0)),
              SizedBox(height: 14.h),
              Text(
                'Before handover condition photos',
                style: listBookSans(
                  13,
                  FontWeight.w600,
                  color: ListBookColors.muted,
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  for (final image in [
                    'assets/images/list_flow_step5_condition_1.jpeg',
                    'assets/images/list_flow_step5_condition_2.jpeg',
                    'assets/images/list_flow_step5_condition_3.jpeg',
                  ]) ...[
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.asset(
                          image,
                          height: 64.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    if (image !=
                        'assets/images/list_flow_step5_condition_3.jpeg')
                      SizedBox(width: 10.w),
                  ],
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'You can pause or edit this listing anytime from My Listings.',
          textAlign: TextAlign.center,
          style: listBookSans(
            14,
            FontWeight.w400,
            color: ListBookColors.muted,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
