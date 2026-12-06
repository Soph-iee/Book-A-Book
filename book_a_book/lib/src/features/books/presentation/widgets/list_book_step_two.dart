import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'list_book_action_button.dart';
import 'list_book_cover_upload_area.dart';
import 'list_book_label_progress.dart';
import 'list_book_manual_entry_action.dart';
import 'list_book_search_result.dart';
import 'list_book_selected_details.dart';
import 'list_book_styles.dart';

class ListBookStepTwo extends StatelessWidget {
  const ListBookStepTwo({
    super.key,
    required this.searchController,
    required this.titleController,
    required this.authorController,
    required this.yearController,
    required this.isSearching,
    required this.searchError,
    required this.results,
    required this.manualEntry,
    required this.selectedBook,
    required this.onSearch,
    required this.onManualEntry,
    required this.onSelectBook,
    required this.onContinue,
    required this.onPhotoUpload,
  });

  final TextEditingController searchController;
  final TextEditingController titleController;
  final TextEditingController authorController;
  final TextEditingController yearController;
  final bool isSearching;
  final String? searchError;
  final List<Book> results;
  final bool manualEntry;
  final Book? selectedBook;
  final VoidCallback onSearch;
  final VoidCallback onManualEntry;
  final ValueChanged<Book> onSelectBook;
  final VoidCallback onContinue;
  final VoidCallback onPhotoUpload;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(Insets.reg, 8.h, Insets.reg, Insets.lg),
      children: [
        const ListBookLabelProgress(step: 2, label: 'Book Details'),
        SizedBox(height: 32.h),
        TextField(
          controller: searchController,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => onSearch(),
          decoration: InputDecoration(
            hintText: 'Search title, author or ISBN',
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 16.w, right: 11.w),
              child: SvgPicture.asset(
                'assets/svg/list_flow_step2_imgIcon.svg',
                width: 18.w,
                height: 18.w,
              ),
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 45.w,
              minHeight: 18.w,
            ),
            suffixIconConstraints: BoxConstraints(
              minWidth: 40.w,
              minHeight: 40.h,
            ),
            suffixIcon: isSearching
                ? Padding(
                    padding: EdgeInsets.all(14.w),
                    child: SizedBox(
                      width: 18.w,
                      height: 18.w,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : IconButton(
                    tooltip: 'Search',
                    onPressed: onSearch,
                    icon: Icon(
                      Icons.search,
                      size: 20.w,
                      color: ListBookColors.forest,
                    ),
                  ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.fromLTRB(0, 25.h, 17.w, 25.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFDAE6D3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: ListBookColors.green),
            ),
            hintStyle: listBookSans(
              18,
              FontWeight.w400,
              color: ListBookColors.ink,
            ),
          ),
        ),
        if (searchError != null) ...[
          SizedBox(height: 12.h),
          Text(
            searchError!,
            style: listBookSans(13, FontWeight.w500, color: AppColors.error),
          ),
        ],
        if (!manualEntry && results.isNotEmpty) ...[
          SizedBox(height: 16.h),
          ...results
              .take(5)
              .map(
                (book) => ListBookSearchResult(
                  book: book,
                  selected: book.id == selectedBook?.id,
                  onTap: () => onSelectBook(book),
                ),
              ),
          ListBookManualEntryAction(
            hasResults: results.isNotEmpty,
            onTap: onManualEntry,
          ),
        ] else if (!manualEntry && !isSearching && results.isEmpty) ...[
          SizedBox(height: 20.h),
          Text(
            'Search for a title or author, or add your book details manually.',
            style: listBookSans(
              14,
              FontWeight.w400,
              color: ListBookColors.muted,
              height: 1.5,
            ),
          ),
          ListBookManualEntryAction(
            hasResults: results.isNotEmpty,
            onTap: onManualEntry,
          ),
        ],
        if (manualEntry || selectedBook != null) ...[
          SizedBox(height: 24.h),
          ListBookSelectedDetails(
            manualEntry: manualEntry,
            coverUploadArea: ListBookCoverUploadArea(
              imageUrl: selectedBook?.primaryCoverUrl,
              onUploadTap: onPhotoUpload,
            ),
            titleController: titleController,
            authorController: authorController,
            yearController: yearController,
            decoration: _bookDetailsDecoration(),
          ),
        ],
        SizedBox(height: 32.h),
        ListBookActionButton(
          label: 'Continue',
          onPressed: onContinue,
          height: 68.h,
          trailing: SvgPicture.asset(
            'assets/svg/list_flow_step2_imgContainer2.svg',
            width: 13.333.w,
            height: 13.333.h,
          ),
        ),
      ],
    );
  }

  InputDecoration _bookDetailsDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 9.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: const BorderSide(color: Color(0xFFDAE6D3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4.r),
        borderSide: const BorderSide(color: ListBookColors.green),
      ),
    );
  }
}
