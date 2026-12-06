import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'borrow_date_content.dart';
import 'borrow_how_it_works_card.dart';
import 'borrow_safety_tips_card.dart';

class BorrowConfidenceContent extends StatefulWidget {
  const BorrowConfidenceContent({
    super.key,
    required this.book,
    this.selection,
  });

  final Book book;
  final BorrowDateSelection? selection;

  @override
  State<BorrowConfidenceContent> createState() =>
      _BorrowConfidenceContentState();
}

class _BorrowConfidenceContentState extends State<BorrowConfidenceContent> {
  final _safetyTipsKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(Insets.lg, Insets.xl, Insets.lg, Insets.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 640.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.shield_rounded, size: 40.w, color: AppColors.primary),
              Insets.md.verticalSpace,
              Text(
                'Borrow with confidence',
                textAlign: TextAlign.center,
                style: AppTextStyle.heroTitle.copyWith(
                  color: AppColors.primary,
                ),
              ),
              Insets.sm.verticalSpace,
              Text(
                'Your safety and the security of our community\'s books are '
                'our top priority.',
                textAlign: TextAlign.center,
                style: AppTextStyle.heroBody.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Insets.xl.verticalSpace,
              const BorrowHowItWorksCard(),
              Insets.md.verticalSpace,
              BorrowSafetyTipsCard(key: _safetyTipsKey),
              Insets.md.verticalSpace,
              Text(
                'BookaBook helps readers connect but does not take '
                'responsibility for in-person meetup incidents.',
                textAlign: TextAlign.center,
                style: AppTextStyle.statLabel.copyWith(
                  color: AppColors.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              Insets.lg.verticalSpace,
              Divider(
                height: 1.h,
                color: AppColors.outlineVariant.withValues(alpha: 0.6),
              ),
              Insets.lg.verticalSpace,
              _RequestButton(onPressed: _showUnavailableMessage),
              Insets.sm.verticalSpace,
              _SafetyTipsButton(onPressed: _scrollToSafetyTips),
            ],
          ),
        ),
      ),
    );
  }

  void _scrollToSafetyTips() {
    final targetContext = _safetyTipsKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      alignment: 0.1,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _showUnavailableMessage() {
    final selection = widget.selection;
    final dateFormat = DateFormat('d MMMM');
    final scheduleMessage = selection == null
        ? ''
        : ' Selected: ${dateFormat.format(selection.startDate)} - '
              '${dateFormat.format(selection.returnDate)} '
              'at ${selection.collectionTime}.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Request for ${widget.book.title} was not submitted; request '
          'creation is not connected yet.$scheduleMessage',
        ),
      ),
    );
  }
}

class _RequestButton extends StatelessWidget {
  const _RequestButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          minimumSize: Size.fromHeight(52.h),
          padding: EdgeInsets.symmetric(horizontal: Insets.lg),
          shape: const StadiumBorder(),
          textStyle: AppTextStyle.buttonLabel,
        ),
        child: const Text('Request this book'),
      ),
    );
  }
}

class _SafetyTipsButton extends StatelessWidget {
  const _SafetyTipsButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: Size.fromHeight(52.h),
          padding: EdgeInsets.symmetric(horizontal: Insets.lg),
          side: BorderSide(color: AppColors.primary, width: 1.w),
          shape: const StadiumBorder(),
          textStyle: AppTextStyle.buttonLabel,
        ),
        child: const Text('Read safety tips'),
      ),
    );
  }
}
