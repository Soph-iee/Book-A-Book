import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class CollectionTimeSelector extends StatelessWidget {
  const CollectionTimeSelector({
    super.key,
    required this.selectedTime,
    required this.onSelected,
  });

  final String selectedTime;
  final ValueChanged<String> onSelected;

  static const _times = ['15:00', '16:00', '17:00', '18:00', '19:00'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var index = 0; index < _times.length; index++) ...[
            if (index > 0) Insets.sm.horizontalSpace,
            _TimeChip(
              time: _times[index],
              selected: selectedTime == _times[index],
              onTap: () => onSelected(_times[index]),
            ),
          ],
        ],
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.time,
    required this.selected,
    required this.onTap,
  });

  final String time;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: ValueKey('collection-time-$time'),
      onTap: onTap,
      borderRadius: AppRadius.pillAll,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(
          horizontal: Insets.md,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.05)
              : AppColors.white,
          borderRadius: AppRadius.pillAll,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outlineVariant,
            width: selected ? 2.w : 1.w,
          ),
        ),
        child: Text(
          time,
          style: AppTextStyle.label.copyWith(
            color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
