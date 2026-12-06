import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_theme.dart';
import 'list_book_date_button.dart';
import 'list_book_duration_chip.dart';
import 'list_book_form_section.dart';
import 'list_book_segment_progress.dart';
import 'list_book_styles.dart';
import 'list_book_text_area.dart';

class ListBookStepFour extends StatelessWidget {
  const ListBookStepFour({
    super.key,
    required this.readerNoteController,
    required this.readerNoteDecoration,
    required this.availableFrom,
    required this.availableUntil,
    required this.lendingDays,
    required this.locationController,
    required this.fieldDecoration,
    required this.onFromSelected,
    required this.onUntilSelected,
    required this.onLendingDaysSelected,
  });

  final TextEditingController readerNoteController;
  final InputDecoration readerNoteDecoration;
  final DateTime? availableFrom;
  final DateTime? availableUntil;
  final int lendingDays;
  final TextEditingController locationController;
  final InputDecoration fieldDecoration;
  final ValueChanged<DateTime> onFromSelected;
  final ValueChanged<DateTime> onUntilSelected;
  final ValueChanged<int> onLendingDaysSelected;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(Insets.reg, 8.h, Insets.reg, Insets.lg),
      children: [
        const ListBookSegmentProgress(step: 4),
        SizedBox(height: 22.h),
        Text(
          'Set your lending preferences.',
          style: listBookSerif(
            28,
            FontWeight.w600,
            color: ListBookColors.ink,
            height: 1.25,
          ),
        ),
        SizedBox(height: 24.h),
        ListBookFormSection(
          icon: 'assets/svg/list_flow_step4_imgContainer.svg',
          title: 'Reader Note (Optional)',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add a brief note about the condition, why you loved it, or '
                'what to look out for.',
                style: listBookSans(
                  14,
                  FontWeight.w400,
                  color: ListBookColors.muted,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 10.h),
              ListBookTextArea(
                controller: readerNoteController,
                hint:
                    'E.g., Minor dog-ears on chapter 3, but otherwise pristine!',
                decoration: readerNoteDecoration,
              ),
            ],
          ),
        ),
        SizedBox(height: 22.h),
        ListBookFormSection(
          icon: 'assets/svg/list_flow_step4_imgContainer1.svg',
          title: 'Availability',
          child: Row(
            children: [
              Expanded(
                child: ListBookDateButton(
                  label: 'From',
                  date: availableFrom,
                  onSelected: onFromSelected,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ListBookDateButton(
                  label: 'Until',
                  date: availableUntil,
                  onSelected: onUntilSelected,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 22.h),
        ListBookFormSection(
          icon: 'assets/svg/list_flow_step4_imgContainer2.svg',
          title: 'Max Lending Duration',
          child: Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [7, 14, 21]
                .map(
                  (days) => ListBookDurationChip(
                    days: days,
                    selected: lendingDays == days,
                    onSelected: onLendingDaysSelected,
                  ),
                )
                .toList(),
          ),
        ),
        SizedBox(height: 22.h),
        ListBookFormSection(
          icon: 'assets/svg/list_flow_step4_imgContainer6.svg',
          title: 'Preferred Meetup Area',
          child: TextField(
            controller: locationController,
            decoration: fieldDecoration
                .copyWith(hintText: 'Enter meetup area')
                .copyWith(
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(14.w),
                    child: SvgPicture.asset(
                      'assets/svg/list_flow_step4_imgIcon.svg',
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
        ),
      ],
    );
  }
}
