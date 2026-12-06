import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookActionButton extends StatelessWidget {
  const ListBookActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final double? height;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: ListBookColors.forest,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, height ?? 52.h),
          shape: const StadiumBorder(),
          textStyle: listBookSans(14, FontWeight.w600, color: Colors.white),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            SizedBox(width: 8.w),
            trailing ?? Icon(Icons.arrow_forward, size: 17.w),
          ],
        ),
      ),
    );
  }
}
