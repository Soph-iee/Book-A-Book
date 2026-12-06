import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_styles.dart';

class ListBookDateButton extends StatelessWidget {
  const ListBookDateButton({
    super.key,
    required this.label,
    required this.date,
    required this.onSelected,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final display = date == null
        ? 'mm/dd/yyyy'
        : '${date!.month.toString().padLeft(2, '0')}/'
              '${date!.day.toString().padLeft(2, '0')}/${date!.year}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: listBookSans(12, FontWeight.w400, color: ListBookColors.muted),
        ),
        SizedBox(height: 4.h),
        OutlinedButton(
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
            );
            if (picked != null) onSelected(picked);
          },
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 48.h),
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            backgroundColor: Colors.white,
            side: const BorderSide(color: ListBookColors.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Text(
            display,
            style: listBookSans(14, FontWeight.w400, color: ListBookColors.ink),
          ),
        ),
      ],
    );
  }
}
