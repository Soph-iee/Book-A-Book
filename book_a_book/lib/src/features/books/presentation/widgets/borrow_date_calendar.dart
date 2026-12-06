import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'collection_time_selector.dart';

class BorrowDateCalendar extends StatelessWidget {
  const BorrowDateCalendar({
    super.key,
    required this.month,
    required this.minimumDate,
    required this.startDate,
    required this.returnDate,
    required this.collectionTime,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDateSelected,
    required this.onCollectionTimeSelected,
  });

  final DateTime month;
  final DateTime minimumDate;
  final DateTime startDate;
  final DateTime? returnDate;
  final String collectionTime;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onCollectionTimeSelected;

  @override
  Widget build(BuildContext context) {
    final firstAllowedMonth = DateTime(minimumDate.year, minimumDate.month);
    final canGoPrevious = DateTime(month.year, month.month).isAfter(
      firstAllowedMonth,
    );
    final firstDay = DateTime(month.year, month.month);
    final leadingDays = firstDay.weekday % 7;
    final gridStart = firstDay.subtract(Duration(days: leadingDays));

    return Container(
      padding: EdgeInsets.all(Insets.lg),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.06),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'Previous month',
                onPressed: canGoPrevious ? onPreviousMonth : null,
                icon: Icon(Icons.chevron_left_rounded, size: 24.w),
              ),
              Text(
                DateFormat('MMMM yyyy').format(month),
                style: AppTextStyle.cardTitle.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              IconButton(
                tooltip: 'Next month',
                onPressed: onNextMonth,
                icon: Icon(Icons.chevron_right_rounded, size: 24.w),
              ),
            ],
          ),
          Insets.md.verticalSpace,
          const _WeekdayHeader(),
          Insets.sm.verticalSpace,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 42,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 4.w,
              mainAxisSpacing: 8.h,
              mainAxisExtent: 40.h,
            ),
            itemBuilder: (context, index) {
              final date = gridStart.add(Duration(days: index));
              return _CalendarDay(
                date: date,
                month: month,
                minimumDate: minimumDate,
                startDate: startDate,
                returnDate: returnDate,
                onTap: onDateSelected,
              );
            },
          ),
          Insets.lg.verticalSpace,
          Divider(
            height: 1.h,
            color: AppColors.outlineVariant.withValues(alpha: 0.45),
          ),
          Insets.lg.verticalSpace,
          Text(
            'Collection Time',
            style: AppTextStyle.cardTitle.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          Insets.md.verticalSpace,
          CollectionTimeSelector(
            selectedTime: collectionTime,
            onSelected: onCollectionTimeSelected,
          ),
        ],
      ),
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  const _WeekdayHeader();

  static const _days = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final day in _days)
          Expanded(
            child: SizedBox(
              height: 32.h,
              child: Center(
                child: Text(
                  day,
                  style: AppTextStyle.label.copyWith(
                    color: AppColors.outline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CalendarDay extends StatelessWidget {
  const _CalendarDay({
    required this.date,
    required this.month,
    required this.minimumDate,
    required this.startDate,
    required this.returnDate,
    required this.onTap,
  });

  final DateTime date;
  final DateTime month;
  final DateTime minimumDate;
  final DateTime startDate;
  final DateTime? returnDate;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final isCurrentMonth = date.month == month.month && date.year == month.year;
    final isSelectable = isCurrentMonth && !date.isBefore(minimumDate);
    final isStart = _sameDay(date, startDate);
    final isEnd = returnDate != null && _sameDay(date, returnDate!);
    final isInRange =
        returnDate != null &&
        date.isAfter(startDate) &&
        date.isBefore(returnDate!);
    final isEndpoint = isStart || isEnd;

    return InkWell(
      key: ValueKey(
        'borrow-date-${date.year}-${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}',
      ),
      onTap: isSelectable ? () => onTap(date) : null,
      borderRadius: AppRadius.pillAll,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isEndpoint
              ? AppColors.primary
              : isInRange
              ? AppColors.primary.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: _dayBorderRadius(isStart, isEnd, isInRange),
        ),
        child: Center(
          child: Text(
            '${date.day}',
            style: AppTextStyle.label.copyWith(
              color: isEndpoint
                  ? AppColors.white
                  : !isSelectable
                  ? AppColors.outlineVariant
                  : AppColors.onSurface,
              fontWeight: isEndpoint ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  BorderRadius _dayBorderRadius(bool isStart, bool isEnd, bool isInRange) {
    if ((isStart && isEnd) || (!isInRange && !isStart && !isEnd)) {
      return AppRadius.pillAll;
    }
    if (isStart) {
      return BorderRadius.horizontal(left: Radius.circular(AppRadius.pill));
    }
    if (isEnd) {
      return BorderRadius.horizontal(right: Radius.circular(AppRadius.pill));
    }
    return BorderRadius.zero;
  }

  bool _sameDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
}
