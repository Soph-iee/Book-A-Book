import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import 'list_book_entry_method.dart';
import 'list_book_entry_option.dart';
import 'list_book_label_progress.dart';
import 'list_book_reassurance_card.dart';
import 'list_book_styles.dart';

class ListBookStepOne extends StatelessWidget {
  const ListBookStepOne({
    super.key,
    required this.entryMethod,
    required this.searchController,
    required this.searchDecoration,
    required this.onMethodChanged,
    required this.onSearchSubmitted,
  });

  final ListBookEntryMethod entryMethod;
  final TextEditingController searchController;
  final InputDecoration searchDecoration;
  final ValueChanged<ListBookEntryMethod> onMethodChanged;
  final ValueChanged<String> onSearchSubmitted;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(Insets.reg, 0, Insets.reg, Insets.lg),
      children: [
        const ListBookLabelProgress(step: 1, label: 'Getting Started'),
        SizedBox(height: 28.h),
        Text(
          'Share a book from your shelf.',
          textAlign: TextAlign.center,
          style: listBookSerif(
            28,
            FontWeight.w600,
            color: ListBookColors.ink,
            height: 1.2,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Help another reader discover a story you loved.',
          textAlign: TextAlign.center,
          style: listBookSans(
            18,
            FontWeight.w400,
            color: ListBookColors.muted,
            height: 1.55,
          ),
        ),

        SizedBox(height: 12.h),
        ListBookEntryOption(
          method: ListBookEntryMethod.search,
          selectedMethod: entryMethod,
          icon: 'assets/svg/list_flow_step1_imgContainer8.svg',
          title: 'Search by title or author',
          subtitle: 'Find details from our library database',
          onSelected: onMethodChanged,
        ),
        SizedBox(height: 12.h),
        ListBookEntryOption(
          method: ListBookEntryMethod.manual,
          selectedMethod: entryMethod,
          icon: 'assets/svg/list_flow_step1_imgContainer9.svg',
          title: 'Add book manually',
          subtitle: 'Enter details yourself if not found',
          onSelected: onMethodChanged,
        ),
        if (entryMethod == ListBookEntryMethod.search ||
            entryMethod == ListBookEntryMethod.scan) ...[
          SizedBox(height: 24.h),
          TextField(
            controller: searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: onSearchSubmitted,
            decoration: searchDecoration.copyWith(
              hintText: entryMethod == ListBookEntryMethod.scan
                  ? 'Enter ISBN'
                  : 'Enter book title or author...',
              prefixIcon: Padding(
                padding: EdgeInsets.all(14.w),
                child: SvgPicture.asset(
                  'assets/svg/list_flow_step1_imgIcon.svg',
                  width: 18.w,
                  height: 18.w,
                ),
              ),
              prefixIconConstraints: BoxConstraints(
                minWidth: 44.w,
                minHeight: 44.h,
              ),
            ),
          ),
        ],
        SizedBox(height: 28.h),
        const ListBookReassuranceCard(),
      ],
    );
  }
}
