import 'package:flutter/material.dart';

class CircleAvatarImage extends StatelessWidget {
  final String imageAsset;
  final double size;

  const CircleAvatarImage({
    super.key,
    required this.imageAsset,
    this.size = 55,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        imageAsset,
        width: size,
        height: size,
        fit: .cover,
      ),
    );
  }
}
