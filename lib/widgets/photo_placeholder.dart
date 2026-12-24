import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PhotoPlaceholder extends StatelessWidget {
  const PhotoPlaceholder({
    super.key,
    required this.label,
    this.aspectRatio = 4 / 3,
  });

  final String label;
  final double aspectRatio; // width / height

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        decoration: BoxDecoration(
          color: context.tileColor,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: context.mutedColor)),
      ),
    );
  }
}
