import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_styles.dart';

class ListBookManualEntryAction extends StatelessWidget {
  const ListBookManualEntryAction({
    super.key,
    required this.hasResults,
    required this.onTap,
  });

  final bool hasResults;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0x80F1F5EB),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x80DAE6D3))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/svg/list_flow_step2_imgIcon1.svg',
                width: 13.5.w,
                height: 12.h,
              ),
              SizedBox(width: 12.w),
              Flexible(
                child: Text(
                  hasResults
                      ? "Can't find your book? Add details\nmanually"
                      : 'Add book details manually',
                  textAlign: TextAlign.center,
                  style: listBookSans(
                    14,
                    FontWeight.w600,
                    color: ListBookColors.forest,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
