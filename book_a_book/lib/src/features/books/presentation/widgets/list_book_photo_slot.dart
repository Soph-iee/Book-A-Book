import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'list_book_styles.dart';

class ListBookPhotoSlot extends StatelessWidget {
  const ListBookPhotoSlot({
    super.key,
    required this.title,
    required this.onTap,
    this.icon,
    this.image,
    this.filled = false,
  });

  final String title;
  final String? icon;
  final String? image;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: filled ? const Color(0xFFDAE6D3) : ListBookColors.border,
            width: filled ? 2 : 1,
            style: filled ? BorderStyle.solid : BorderStyle.none,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: image != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(image!, fit: BoxFit.cover),
                  Positioned(
                    left: 10.w,
                    top: 10.h,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: ListBookColors.forest,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        'Spine',
                        style: listBookSans(
                          11,
                          FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10.w,
                    right: 10.w,
                    bottom: 10.h,
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 7.h),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                      child: Center(
                        child: Text(
                          'Retake',
                          style: listBookSans(
                            12,
                            FontWeight.w500,
                            color: ListBookColors.ink,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEBEFE6),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(icon!, width: 24.w, height: 24.w),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    title,
                    style: listBookSerif(
                      13,
                      FontWeight.w700,
                      color: ListBookColors.muted,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
