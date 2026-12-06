import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class BorrowDateSummaryCard extends StatelessWidget {
  const BorrowDateSummaryCard({
    super.key,
    required this.startDate,
    required this.returnDate,
    required this.durationDays,
  });

  final DateTime startDate;
  final DateTime? returnDate;
  final int? durationDays;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMMM');
    final durationLabel = switch (durationDays) {
      1 => '1 day selected',
      final days? when days > 1 => '$days days selected',
      _ => 'Choose a return date',
    };
    final dateRange = returnDate == null
        ? '${dateFormat.format(startDate)} - Select return date'
        : '${dateFormat.format(startDate)} - ${dateFormat.format(returnDate!)}';

    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DURATION',
                  style: AppTextStyle.statLabel.copyWith(
                    color: AppColors.outline,
                    letterSpacing: 0.6,
                  ),
                ),
                Insets.xs.verticalSpace,
                Text(
                  durationLabel,
                  style: AppTextStyle.sectionTitle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Insets.sm.horizontalSpace,
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  dateRange,
                  textAlign: TextAlign.end,
                  style: AppTextStyle.label.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Return by 6 PM',
                  style: AppTextStyle.statLabel.copyWith(
                    color: AppColors.outline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
