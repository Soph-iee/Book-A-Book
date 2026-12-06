import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import 'list_book_styles.dart';

class ListBookTopBar extends StatelessWidget {
  const ListBookTopBar({super.key, required this.onBack, required this.onExit});

  final VoidCallback onBack;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Insets.reg, vertical: 12.h),
      child: SizedBox(
        height: 40.h,
        child: Row(
          children: [
            SizedBox(
              width: 44.w,
              child: IconButton(
                padding: EdgeInsets.zero,
                tooltip: 'Back',
                onPressed: onBack,
                icon: SvgPicture.asset(
                  'assets/svg/list_flow_step1_imgContainer6.svg',
                  width: 18.w,
                  height: 18.w,
                ),
              ),
            ),
            Expanded(
              child: Text(
                'List a Book',
                textAlign: TextAlign.center,
                style: listBookSerif(
                  24,
                  FontWeight.w600,
                  color: ListBookColors.forest,
                ),
              ),
            ),
            SizedBox(
              width: 44.w,
              child: TextButton(
                onPressed: onExit,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size(44.w, 36.h),
                ),
                child: Text(
                  'Exit',
                  style: listBookSans(
                    14,
                    FontWeight.w600,
                    color: ListBookColors.muted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
