import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/color.dart';

class ConditionPhoto {
  const ConditionPhoto({
    required this.label,
    required this.placeholderAssetPath,
    this.imageUrl,
  });

  final String label;
  final String placeholderAssetPath;
  final String? imageUrl;
}

class ConditionPhotoGallery extends StatelessWidget {
  const ConditionPhotoGallery({super.key, required this.photos});

  final List<ConditionPhoto> photos;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        _ConditionPhotoTile(photo: photos.first, aspectRatio: 1.2),
        if (photos.length == 3) ...[
          Insets.sm.verticalSpace,
          Row(
            children: [
              Expanded(
                child: _ConditionPhotoTile(
                  photo: photos[1],
                  aspectRatio: 1.2,
                ),
              ),
              Insets.sm.horizontalSpace,
              Expanded(
                child: _ConditionPhotoTile(
                  photo: photos[2],
                  aspectRatio: 1.2,
                ),
              ),
            ],
          ),
        ] else if (photos.length == 2) ...[
          Insets.sm.verticalSpace,
          _ConditionPhotoTile(photo: photos[1], aspectRatio: 1.2),
        ] else if (photos.length > 3) ...[
          Insets.sm.verticalSpace,
          Row(
            children: [
              Expanded(
                child: _ConditionPhotoTile(
                  photo: photos[1],
                  aspectRatio: 1.2,
                ),
              ),
              Insets.sm.horizontalSpace,
              Expanded(
                child: _ConditionPhotoTile(
                  photo: photos[2],
                  aspectRatio: 1.2,
                ),
              ),
            ],
          ),
          for (final photo in photos.skip(3)) ...[
            Insets.sm.verticalSpace,
            _ConditionPhotoTile(photo: photo, aspectRatio: 2.5),
          ],
        ],
      ],
    );
  }
}

class _ConditionPhotoTile extends StatelessWidget {
  const _ConditionPhotoTile({required this.photo, required this.aspectRatio});

  final ConditionPhoto photo;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.outlineVariant.withValues(alpha: 0.6)),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.06),
              blurRadius: 8.r,
              offset: Offset(0, 3.h),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: AppRadius.mdAll,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildImage(),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppColors.ink.withValues(alpha: 0.58),
                    ],
                    stops: const [0.45, 1],
                  ),
                ),
              ),
              Positioned(
                left: Insets.md,
                bottom: Insets.sm,
                child: Text(
                  photo.label,
                  style: AppTextStyle.label.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    final imageUrl = photo.imageUrl;
    if (imageUrl == null || imageUrl.isEmpty) {
      return Image.asset(photo.placeholderAssetPath, fit: BoxFit.cover);
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) =>
          Image.asset(photo.placeholderAssetPath, fit: BoxFit.cover),
      errorWidget: (context, url, error) =>
          Image.asset(photo.placeholderAssetPath, fit: BoxFit.cover),
    );
  }
}
