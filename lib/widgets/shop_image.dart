import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shows a photo. The link can be a full web link (https://...) or a path
/// from the web folder, like images/p01.jpg. If there is no link, or the
/// photo cannot load, it shows a grey box with a label instead.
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

  /// images/p01.jpg -> http://your-site/images/p01.jpg (works on every page)
  static String resolve(String link) {
    if (link.startsWith('http://') || link.startsWith('https://')) return link;
    return Uri.base.resolve('/${link.replaceFirst(RegExp(r'^/+'), '')}').toString();
  }

  Widget _box(BuildContext context) {
    return Container(
      color: context.tileColor,
      alignment: Alignment.center,
      child: Text(label, style: TextStyle(color: context.mutedColor)),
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
            ? _box(context)
            : Image.network(
                resolve(link),
                fit: BoxFit.cover,
                // lets photos from other websites show even without CORS
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                loadingBuilder: (context, child, progress) =>
                    progress == null
                        ? child
                        : Container(color: context.tileColor),
                errorBuilder: (context, error, stack) => _box(context),
              ),
      ),
    );
  }
}
