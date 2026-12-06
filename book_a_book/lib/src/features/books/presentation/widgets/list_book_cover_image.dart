import 'package:flutter/material.dart';

class ListBookCoverImage extends StatelessWidget {
  const ListBookCoverImage({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    required this.fallback,
  });

  final String? imageUrl;
  final double width;
  final double height;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Image.asset(
          fallback,
          width: width,
          height: height,
          fit: BoxFit.cover,
        ),
      );
    }
    return Image.asset(
      fallback,
      width: width,
      height: height,
      fit: BoxFit.cover,
    );
  }
}
