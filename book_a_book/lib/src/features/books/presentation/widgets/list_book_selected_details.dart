import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_labeled_input.dart';
import 'list_book_styles.dart';

class ListBookSelectedDetails extends StatelessWidget {
  const ListBookSelectedDetails({
    super.key,
    required this.manualEntry,
    required this.coverUploadArea,
    required this.titleController,
    required this.authorController,
    required this.yearController,
    required this.decoration,
  });

  final bool manualEntry;
  final Widget coverUploadArea;
  final TextEditingController titleController;
  final TextEditingController authorController;
  final TextEditingController yearController;
  final InputDecoration decoration;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: EdgeInsets.only(top: 12.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFDAE6D3)),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Column(
              children: [
                Container(
                  height: 4.h,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFB3F1C0), Color(0xFF2F6842)],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(25.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!manualEntry) ...[
                        coverUploadArea,
                        SizedBox(height: 12.h),
                        Center(
                          child: Text(
                            'JPEG or PNG, max 2MB',
                            style: listBookSans(
                              12,
                              FontWeight.w500,
                              color: ListBookColors.border,
                            ),
                          ),
                        ),
                        SizedBox(height: 32.h),
                      ],
                      ListBookLabeledInput(
                        label: 'Title',
                        controller: titleController,
                        style: listBookSans(
                          18,
                          FontWeight.w400,
                          color: ListBookColors.ink,
                        ),
                        decoration: decoration,
                      ),
                      SizedBox(height: 24.h),
                      ListBookLabeledInput(
                        label: 'Author',
                        controller: authorController,
                        style: listBookSans(
                          18,
                          FontWeight.w400,
                          color: ListBookColors.ink,
                        ),
                        decoration: decoration,
                      ),
                      SizedBox(height: 24.h),
                      ListBookLabeledInput(
                        label: 'Publication Year (Optional)',
                        controller: yearController,
                        style: listBookSans(
                          16,
                          FontWeight.w400,
                          color: ListBookColors.ink,
                        ),
                        decoration: decoration,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 16.w,
          top: 0,
          child: Container(
            color: ListBookColors.canvas,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text(
              manualEntry ? 'BOOK DETAILS' : 'SELECTED BOOK',
              style: listBookSans(
                12,
                FontWeight.w500,
                color: ListBookColors.forest,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
