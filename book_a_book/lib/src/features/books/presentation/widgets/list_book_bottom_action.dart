import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_theme.dart';
import 'list_book_action_button.dart';

class ListBookBottomAction extends StatelessWidget {
  const ListBookBottomAction({
    super.key,
    required this.step,
    required this.onPressed,
    this.isLoading = false,
  });

  final int step;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    if (step == 4) {
      return ListBookActionButton(
        label: 'Preview listing',
        onPressed: onPressed,
      );
    }

    final label = isLoading
        ? 'Publishing...'
        : switch (step) {
            1 => 'Find my book',
            2 => 'Continue',
            3 => 'Continue',
            _ => 'Publish listing',
          };

    return Padding(
      padding: EdgeInsets.fromLTRB(Insets.reg, 14.h, Insets.reg, 10.h),
      child: ListBookActionButton(
        label: label,
        onPressed: isLoading ? null : onPressed,
        trailing: isLoading
            ? SizedBox(
                width: 16.w,
                height: 16.w,
                child: const CircularProgressIndicator(strokeWidth: 2),
              )
            : null,
      ),
    );
  }
}
