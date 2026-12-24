import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shows a photo from an image link. If there is no link yet, or the photo
/// cannot load, it shows a grey box with a label instead.
class ShopImage extends StatelessWidget {
  const ShopImage({
    super.key,
    this.url,
    this.label = '[Photo]',
    this.aspectRatio = 4 / 3,
  });

  final String? url;
  final String label;
  final double aspectRatio; // width / height

  Widget _box() {
    return Container(
      color: AppTheme.tile,
      alignment: Alignment.center,
      child: Text(label, style: const TextStyle(color: AppTheme.muted)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final link = url;
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: (link == null || link.isEmpty)
            ? _box()
            : Image.network(
                link,
                fit: BoxFit.cover,
                // lets photos from other websites show even without CORS
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : Container(color: AppTheme.tile),
                errorBuilder: (context, error, stack) => _box(),
              ),
      ),
    );
  }
}
