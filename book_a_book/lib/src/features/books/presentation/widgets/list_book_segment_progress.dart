import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookSegmentProgress extends StatelessWidget {
  const ListBookSegmentProgress({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: List.generate(
            5,
            (index) => Expanded(
              child: Container(
                height: 7.h,
                margin: EdgeInsets.only(right: index == 4 ? 0 : 7.w),
                decoration: BoxDecoration(
                  color: index < step
                      ? ListBookColors.forest
                      : const Color(0xFFE5EAE0),
                  borderRadius: BorderRadius.circular(99.r),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Step $step of 5',
          style: listBookSerif(
            11,
            FontWeight.w400,
            color: ListBookColors.muted,
          ),
        ),
      ],
    );
  }
}
