import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class ConditionChecklistCard extends StatelessWidget {
  const ConditionChecklistCard({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.fact_check_outlined,
                size: 20.w,
                color: AppColors.primary,
              ),
              Insets.sm.horizontalSpace,
              Text(
                'Condition checklist',
                style: AppTextStyle.cardTitle.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          for (final item in items) ...[
            Insets.sm.verticalSpace,
            Row(
              children: [
                Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    color: AppColors.onboardingGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    size: 16.w,
                    color: AppColors.primary,
                  ),
                ),
                Insets.sm.horizontalSpace,
                Expanded(
                  child: Text(
                    item,
                    style: AppTextStyle.body.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
