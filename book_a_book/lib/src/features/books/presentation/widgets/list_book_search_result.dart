import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'list_book_cover_image.dart';
import 'list_book_styles.dart';

class ListBookSearchResult extends StatelessWidget {
  const ListBookSearchResult({
    super.key,
    required this.book,
    required this.selected,
    required this.onTap,
  });

  final Book book;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              border: Border.all(
                color: selected ? ListBookColors.green : ListBookColors.border,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                ListBookCoverImage(
                  imageUrl: book.primaryCoverUrl,
                  width: 56.w,
                  height: 80.h,
                  fallback: 'assets/images/list_flow_step2_search_result.jpeg',
                ),
                SizedBox(width: 24.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: listBookSans(
                          14,
                          FontWeight.w600,
                          color: ListBookColors.ink,
                        ),
                      ),
                      Text(
                        book.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: listBookSans(
                          12,
                          FontWeight.w500,
                          color: ListBookColors.muted,
                        ),
                      ),
                      if (book.isbn != null)
                        Text(
                          'ISBN: ${book.isbn}',
                          style: listBookSans(
                            11,
                            FontWeight.w400,
                            color: ListBookColors.muted,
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
}
