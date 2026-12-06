import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookLabelProgress extends StatelessWidget {
  const ListBookLabelProgress({
    super.key,
    required this.step,
    required this.label,
  });

  final int step;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Step $step of 5',
              style: listBookSans(
                12,
                FontWeight.w500,
                color: ListBookColors.muted,
              ),
            ),
            Text(
              label,
              style: listBookSans(
                12,
                FontWeight.w500,
                color: ListBookColors.forest,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(99.r),
          child: LinearProgressIndicator(
            value: step / 5,
            minHeight: 7.h,
            backgroundColor: const Color(0xFFDAE6D3),
            valueColor: const AlwaysStoppedAnimation(ListBookColors.forest),
          ),
        ),
      ],
    );
  }
}
