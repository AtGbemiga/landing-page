import 'package:flutter/material.dart';

class ImageIconWidget extends StatelessWidget {
  final String assetPath;
  final double size;
  final Color? color;

  const ImageIconWidget({
    super.key,
    required this.assetPath,
    this.size = 18,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      color: color, // optional tint
      fit: BoxFit.contain,
    );
  }
}
