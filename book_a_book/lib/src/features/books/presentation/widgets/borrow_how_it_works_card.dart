import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class BorrowHowItWorksCard extends StatelessWidget {
  const BorrowHowItWorksCard({super.key});

  static const _steps = [
    'Request the book.',
    'Await approval from the owner.',
    'Meet in a public place.',
    'Return the book by the agreed date.',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.06),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How it works',
            style: AppTextStyle.sectionTitle.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          Insets.md.verticalSpace,
          Divider(
            height: 1.h,
            color: AppColors.outlineVariant.withValues(alpha: 0.6),
          ),
          Insets.lg.verticalSpace,
          for (var index = 0; index < _steps.length; index++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28.w,
                  height: 28.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == 0
                        ? AppColors.primary
                        : AppColors.onboardingGreen,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: AppTextStyle.label.copyWith(
                      color: index == 0
                          ? AppColors.white
                          : AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Insets.md.horizontalSpace,
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 2.h),
                    child: Text(
                      _steps[index],
                      style: AppTextStyle.body.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (index < _steps.length - 1) Insets.md.verticalSpace,
          ],
        ],
      ),
    );
  }
}
