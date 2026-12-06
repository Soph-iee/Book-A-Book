import 'package:book_a_book/src/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/color.dart';

class EscrowStat extends StatelessWidget {
  const EscrowStat({
    super.key,
    required this.value,
    required this.label,
    this.accent = false,
  });

  final String value;
  final String label;

  final bool accent;


  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.statValue.copyWith(color: AppColors.ink),
        ),
        Insets.xs.horizontalSpace,
        Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.statLabel.copyWith(
            color: accent ? AppColors.brandGreen : AppColors.inkMuted,
          ),
        ),
      ],
    );
  }
}
