import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_styles.dart';

class ListBookFormSection extends StatelessWidget {
  const ListBookFormSection({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
  });

  final String icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(icon, width: 18.w, height: 18.w),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                title,
                style: listBookSans(
                  16,
                  FontWeight.w400,
                  color: ListBookColors.ink,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        child,
      ],
    );
  }
}
