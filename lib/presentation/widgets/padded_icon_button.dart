import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaddedIconButton extends StatelessWidget {
  final String iconAsset;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final ColorFilter? colorFilter;

  const PaddedIconButton({
    super.key,
    required this.iconAsset,
    this.onTap,
    this.padding = const .all(8),
    this.colorFilter,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: SvgPicture.asset(
          iconAsset,
          colorFilter: colorFilter,
        ),
      ),
    );
  }
}
