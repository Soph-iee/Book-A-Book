import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_cover_image.dart';
import 'list_book_styles.dart';

class ListBookCoverUploadArea extends StatelessWidget {
  const ListBookCoverUploadArea({
    super.key,
    required this.imageUrl,
    required this.onUploadTap,
  });

  final String? imageUrl;
  final VoidCallback onUploadTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        width: double.infinity,
        height: 392.h,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ListBookCoverImage(
              imageUrl: imageUrl,
              width: double.infinity,
              height: 392.h,
              fallback: 'assets/images/list_flow_step2_selected_book.jpeg',
            ),
            Center(
              child: Material(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(8.r),
                child: InkWell(
                  onTap: onUploadTap,
                  borderRadius: BorderRadius.circular(8.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 13.w,
                      vertical: 9.h,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          'assets/svg/list_flow_step2_imgIcon2.svg',
                          width: 15.w,
                          height: 15.h,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Upload Cover',
                          style: listBookSans(
                            12,
                            FontWeight.w500,
                            color: ListBookColors.muted,
                          ),
                        ),
                      ],
                    ),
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
