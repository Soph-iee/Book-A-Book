import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import '../../../../core/widgets/buttons.dart';
import 'borrow_book_context_card.dart';
import 'borrow_date_calendar.dart';
import 'borrow_date_summary_card.dart';

class BorrowDateSelection {
  const BorrowDateSelection({
    required this.startDate,
    required this.returnDate,
    required this.collectionTime,
  });

  final DateTime startDate;
  final DateTime returnDate;
  final String collectionTime;
}

class BorrowDateContent extends StatefulWidget {
  const BorrowDateContent({
    super.key,
    required this.book,
    required this.onContinue,
    this.initialDate,
  });

  final Book book;
  final ValueChanged<BorrowDateSelection> onContinue;
  final DateTime? initialDate;

  @override
  State<BorrowDateContent> createState() => _BorrowDateContentState();
}

class _BorrowDateContentState extends State<BorrowDateContent> {
  late final DateTime _minimumDate;
  late DateTime _focusedMonth;
  late DateTime _startDate;
  late DateTime? _returnDate;
  String _collectionTime = '17:00';

  @override
  void initState() {
    super.initState();
    _minimumDate = _dateOnly(widget.initialDate ?? DateTime.now());
    _focusedMonth = DateTime(_minimumDate.year, _minimumDate.month);
    _startDate = _minimumDate;
    // _returnDate = _startDate.add(const Duration(days: 12));
  }

  @override
  Widget build(BuildContext context) {
    final durationDays = _returnDate?.difference(_startDate).inDays;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(Insets.lg, Insets.xl, Insets.lg, Insets.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'When do you want to read it?',
                style: AppTextStyle.heroTitle.copyWith(
                  color: AppColors.primary,
                ),
              ),
              Insets.sm.verticalSpace,
              Text(
                'Select your collection and return dates.',
                style: AppTextStyle.heroBody.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Insets.lg.verticalSpace,
              BorrowBookContextCard(book: widget.book),
              Insets.md.verticalSpace,
              LenderPreferenceCard(owner: widget.book.owner),
              Insets.md.verticalSpace,
              BorrowDateSummaryCard(
                startDate: _startDate,
                returnDate: _returnDate,
                durationDays: durationDays,
              ),
              Insets.md.verticalSpace,
              PrimaryButton(
                label: 'Continue with these dates',
                icon: Icons.arrow_forward_rounded,
                expand: true,
                onPressed: _returnDate == null
                    ? null
                    : () => widget.onContinue(
                        BorrowDateSelection(
                          startDate: _startDate,
                          returnDate: _returnDate!,
                          collectionTime: _collectionTime,
                        ),
                      ),
              ),
              Insets.xl.verticalSpace,
              BorrowDateCalendar(
                month: _focusedMonth,
                minimumDate: _minimumDate,
                startDate: _startDate,
                returnDate: _returnDate,
                collectionTime: _collectionTime,
                onPreviousMonth: () => _moveMonth(-1),
                onNextMonth: () => _moveMonth(1),
                onDateSelected: _selectDate,
                onCollectionTimeSelected: (time) {
                  setState(() => _collectionTime = time);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectDate(DateTime date) {
    final selectedDate = _dateOnly(date);
    if (selectedDate.isBefore(_minimumDate)) return;

    setState(() {
      _focusedMonth = DateTime(selectedDate.year, selectedDate.month);
      if (_returnDate != null || !selectedDate.isAfter(_startDate)) {
        _startDate = selectedDate;
        _returnDate = null;
      } else {
        _returnDate = selectedDate;
      }
    });
  }

  void _moveMonth(int delta) {
    final nextMonth = DateTime(_focusedMonth.year, _focusedMonth.month + delta);
    final minimumMonth = DateTime(_minimumDate.year, _minimumDate.month);
    if (nextMonth.isBefore(minimumMonth)) return;

    setState(() => _focusedMonth = nextMonth);
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}
