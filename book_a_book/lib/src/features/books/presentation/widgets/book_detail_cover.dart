import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'book_cover.dart';

class BookDetailCover extends StatefulWidget {
  const BookDetailCover({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailCover> createState() => _BookDetailCoverState();
}

class _BookDetailCoverState extends State<BookDetailCover> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final covers = widget.book.coverImageUrls;

    return Padding(
      padding: EdgeInsets.only(top: Insets.sm),
      child: Center(
        child: Container(
          width: 192.w,
          height: 288.h,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.smAll,
            border: Border.all(color: AppColors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppColors.ink.withValues(alpha: 0.12),
                blurRadius: 16.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: AppRadius.smAll,
            child: Stack(
              children: [
                SizedBox(
                  width: 192.w,
                  height: 288.h,
                  child: covers.length > 1
                      ? PageView.builder(
                          controller: _pageController,
                          itemCount: covers.length,
                          onPageChanged: (index) {
                            setState(() => _currentPage = index);
                          },
                          itemBuilder: (context, index) =>
                              _cover(covers[index]),
                        )
                      : _cover(widget.book.primaryCoverUrl),
                ),
                Positioned(
                  top: Insets.sm,
                  right: Insets.sm,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Insets.sm,
                      vertical: Insets.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.onboardingGreen.withValues(alpha: 0.92),
                      borderRadius: AppRadius.smAll,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          'assets/svg/borrow_condition.svg',
                          fit: BoxFit.contain,
                        ),
                        Insets.xs.horizontalSpace,
                        Text(
                          widget.book.condition.label.toUpperCase(),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: AppColors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ),
                if (covers.length > 1)
                  Positioned(
                    bottom: Insets.md,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var index = 0; index < covers.length; index++)
                          Container(
                            width: 6.w,
                            height: 6.w,
                            margin: EdgeInsets.symmetric(horizontal: 3.w),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: index == _currentPage
                                  ? AppColors.primary
                                  : AppColors.inkFaint,
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cover(String? imageUrl) {
    return BookCover(
      imageUrl: imageUrl,
      width: 192.w,
      height: 288.h,
      fit: BoxFit.cover,
      borderRadius: BorderRadius.zero,
      placeholderAssetPath: 'assets/images/explore_popular_americanah.png',
    );
  }
}
