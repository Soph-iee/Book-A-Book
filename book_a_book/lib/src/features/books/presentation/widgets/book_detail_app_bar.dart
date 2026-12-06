import 'package:book_a_book/src/core/router/router_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class BookDetailAppBar extends StatelessWidget {
  const BookDetailAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      toolbarHeight: 56.h,
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      automaticallyImplyLeading: false,
      leadingWidth: 56.w,
      leading: IconButton(
        tooltip: 'Back',
        onPressed: () =>
            context.canPop() ? context.pop() : context.go(AppRoute.books.path),
        icon: _assetIcon('assets/svg/borrow_back.svg'),
      ),
      actions: [
        IconButton(
          tooltip: 'Save book',
          onPressed: () => _showUnavailableMessage(context, 'Saving books'),
          icon: _assetIcon('assets/svg/borrow_bookmark.svg'),
        ),
        IconButton(
          tooltip: 'Share',
          onPressed: () => _showUnavailableMessage(context, 'Sharing'),
          icon: _assetIcon('assets/svg/borrow_share.svg'),
        ),
        Insets.sm.horizontalSpace,
      ],
    );
  }

  void _showUnavailableMessage(BuildContext context, String feature) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$feature is not wired up yet.')));
  }

  Widget _assetIcon(String path) => SizedBox(
    width: 20.w,
    height: 20.w,
    child: SvgPicture.asset(path, fit: BoxFit.contain),
  );
}
