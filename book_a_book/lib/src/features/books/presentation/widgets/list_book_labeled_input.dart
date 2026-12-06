import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookLabeledInput extends StatelessWidget {
  const ListBookLabeledInput({
    super.key,
    required this.label,
    required this.controller,
    required this.decoration,
    this.hint,
    this.requiredField = false,
    this.maxLines = 1,
    this.style,
  });

  final String label;
  final TextEditingController controller;
  final InputDecoration decoration;
  final String? hint;
  final bool requiredField;
  final int maxLines;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          requiredField ? '$label *' : label,
          style: listBookSans(12, FontWeight.w500, color: ListBookColors.muted),
        ),
        SizedBox(height: 4.h),
        TextField(
          key: ValueKey(label),
          controller: controller,
          maxLines: maxLines,
          textCapitalization: TextCapitalization.sentences,
          style: style,
          decoration: decoration,
        ),
      ],
    );
  }
}
