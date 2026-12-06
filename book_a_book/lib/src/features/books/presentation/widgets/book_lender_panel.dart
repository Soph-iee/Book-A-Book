import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';
import 'owner_card.dart';

class BookLenderPanel extends StatelessWidget {
  const BookLenderPanel({super.key, required this.owner});

  final BookOwner? owner;

  @override
  Widget build(BuildContext context) {
    if (owner == null) {
      return Text(
        'Lender details are not available.',
        style: AppTextStyle.body.copyWith(color: AppColors.onSurfaceVariant),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Meet the Lender', style: Theme.of(context).textTheme.titleMedium),
        Insets.md.verticalSpace,
        OwnerCard(owner: owner!),
      ],
    );
  }
}
