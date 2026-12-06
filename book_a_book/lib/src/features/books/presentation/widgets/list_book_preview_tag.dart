import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookPreviewTag extends StatelessWidget {
  const ListBookPreviewTag({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: const Color(0xFFEBEFE6),
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.w, color: ListBookColors.muted),
          SizedBox(width: 4.w),
          Flexible(
            child: Text(
              label,
              style: listBookSans(
                11,
                FontWeight.w500,
                color: ListBookColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
