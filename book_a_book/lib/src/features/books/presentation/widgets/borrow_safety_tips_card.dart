import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class BorrowSafetyTipsCard extends StatelessWidget {
  const BorrowSafetyTipsCard({super.key});

  static const _tips = [
    'Meet in busy public places.',
    'Choose daytime for exchanges.',
    'Keep personal details private.',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                size: 22.w,
                color: AppColors.secondary,
              ),
              Insets.sm.horizontalSpace,
              Text(
                'Safety Tips',
                style: AppTextStyle.sectionTitle.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          Insets.md.verticalSpace,
          for (final tip in _tips) ...[
            Padding(
              padding: EdgeInsets.only(left: Insets.lg),
              child: Text(
                tip,
                style: AppTextStyle.body.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
            Insets.sm.verticalSpace,
          ],
        ],
      ),
    );
  }
}
