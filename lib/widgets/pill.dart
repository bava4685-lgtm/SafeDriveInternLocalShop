import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class Pill extends StatelessWidget {
  const Pill({super.key, required this.text, this.muted = false});

  final String text;
  final bool muted; // true = grey, used for "Out of stock"

  @override
  Widget build(BuildContext context) {
    final color = muted ? context.mutedColor : context.inkColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(text, style: TextStyle(color: color, fontSize: 14)),
    );
  }
}
