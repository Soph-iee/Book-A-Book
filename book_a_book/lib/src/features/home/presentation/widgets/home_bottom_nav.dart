import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/color.dart';

/// Shared five-destination navigation for the signed-in app.
class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onListTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onListTap;

  static const int listIndex = 2;
  static const _navBackground = Color(0xFFF1F5EB);
  static const _listGreen = Color(0xFF2F6842);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 0,
      color: _navBackground,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: SizedBox(
        height: 64.h,
        child: Row(
          children: [
            _Item(
              icon: 'list_flow_step1_imgContainer.svg',
              label: 'Home',
              index: 0,
              current: currentIndex,
              onTap: onTap,
            ),
            _Item(
              icon: 'list_flow_step1_imgContainer1.svg',
              label: 'Explore',
              index: 1,
              current: currentIndex,
              onTap: onTap,
              highlightCurrent: true,
            ),
            Expanded(
              child: Center(
                child: Semantics(
                  button: true,
                  label: 'List a book',
                  child: InkWell(
                    onTap: onListTap ?? () => onTap(listIndex),
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: currentIndex == listIndex ? 48.w : 44.w,
                      height: currentIndex == listIndex ? 48.w : 44.w,
                      decoration: BoxDecoration(
                        color: currentIndex == listIndex
                            ? _listGreen
                            : AppColors.onboardingGreen,
                        shape: BoxShape.circle,
                        border: currentIndex == listIndex
                            ? Border.all(color: _navBackground, width: 3.w)
                            : null,
                        boxShadow: currentIndex == listIndex
                            ? [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 5.r,
                                  offset: Offset(0, 2.h),
                                ),
                              ]
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/svg/list_flow_step1_imgContainer2.svg',
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _Item(
              icon: 'list_flow_step1_imgContainer3.svg',
              label: 'Activity',
              index: 3,
              current: currentIndex,
              onTap: onTap,
            ),
            _Item(
              icon: 'list_flow_step1_imgContainer4.svg',
              label: 'Profile',
              index: 4,
              current: currentIndex,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
    this.highlightCurrent = false,
  });

  final String icon;
  final String label;
  final int index;
  final int current;
  final ValueChanged<int> onTap;
  final bool highlightCurrent;

  @override
  Widget build(BuildContext context) {
    final selected = current == index;
    final highlighted = selected && highlightCurrent;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: InkWell(
          onTap: () => onTap(index),
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 7.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: highlighted ? 30.w : null,
                  height: highlighted ? 30.w : null,
                  alignment: Alignment.center,
                  decoration: highlighted
                      ? const BoxDecoration(
                          color: Color(0xFFA7E5B5),
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: SvgPicture.asset(
                    'assets/svg/$icon',
                    width: 18.w,
                    height: 18.w,
                    colorFilter: highlighted
                        ? const ColorFilter.mode(
                            Color(0xFF14502C),
                            BlendMode.srcIn,
                          )
                        : null,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  label,
                  style: AppTextStyle.statLabel.copyWith(
                    color: selected ? const Color(0xFF14502C) : _inactive,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const _inactive = Color(0xFF414941);
}
