import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_entry_method.dart';
import 'list_book_styles.dart';

class ListBookEntryOption extends StatelessWidget {
  const ListBookEntryOption({
    super.key,
    required this.method,
    required this.selectedMethod,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onSelected,
  });

  final ListBookEntryMethod method;
  final ListBookEntryMethod selectedMethod;
  final String icon;
  final String title;
  final String subtitle;
  final ValueChanged<ListBookEntryMethod> onSelected;

  @override
  Widget build(BuildContext context) {
    final selected = selectedMethod == method;
    return Material(
      color: selected ? ListBookColors.softGreen : Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: () => onSelected(method),
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          constraints: BoxConstraints(minHeight: 94.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected
                  ? ListBookColors.green
                  : ListBookColors.border.withValues(alpha: 0.5),
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: selected
                      ? ListBookColors.green
                      : ListBookColors.softGreen,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  icon,
                  width: 20.w,
                  height: 20.w,
                  colorFilter: selected
                      ? ColorFilter.mode(
                          ListBookColors.softGreen,
                          BlendMode.srcIn,
                        )
                      : ColorFilter.mode(ListBookColors.green, BlendMode.srcIn),
                ),
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: listBookSans(
                        14,
                        FontWeight.w600,
                        color: ListBookColors.ink,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: listBookSans(
                        12,
                        FontWeight.w500,
                        color: ListBookColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                selected ? Icons.radio_button_checked : Icons.circle_outlined,
                size: 22.w,
                color: selected ? ListBookColors.forest : ListBookColors.border,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
