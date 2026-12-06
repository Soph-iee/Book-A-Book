import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_styles.dart';

class ListBookReassuranceCard extends StatelessWidget {
  const ListBookReassuranceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: ListBookColors.softGreen,
        border: Border.all(color: ListBookColors.border.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/svg/list_flow_step1_imgMargin.svg',
            width: 16.w,
            height: 20.w,
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              'You decide your availability, lending period, and public '
              'meetup preference.',
              style: listBookSans(
                12,
                FontWeight.w500,
                color: ListBookColors.muted,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
