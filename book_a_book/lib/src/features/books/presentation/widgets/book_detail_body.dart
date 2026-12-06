import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import 'book_detail_app_bar.dart';
import 'book_detail_cover.dart';
import 'book_detail_tabs.dart';
import 'title_block.dart';

class BookDetailBody extends StatelessWidget {
  const BookDetailBody({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const BookDetailAppBar(),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookDetailCover(book: book),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  Insets.reg,
                  Insets.lg,
                  Insets.reg,
                  Insets.xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitleBlock(book: book),
                    Insets.lg.verticalSpace,
                    BookDetailTabs(book: book),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
