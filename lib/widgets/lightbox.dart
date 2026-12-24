import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../settings/app_settings.dart';
import 'shop_image.dart';

/// Opens a photo full screen, with Previous, Next and Close.
/// The left and right arrow keys also move between photos.
Future<void> showLightbox(BuildContext context, List<String> photos, int start) {
  return showDialog<void>(
    context: context,
    builder: (_) => _Lightbox(photos: photos, start: start),
  );
}

class _Lightbox extends StatefulWidget {
  const _Lightbox({required this.photos, required this.start});

  final List<String> photos;
  final int start;

  @override
  State<_Lightbox> createState() => _LightboxState();
}

class _LightboxState extends State<_Lightbox> {
  late int _i = widget.start;

  void _go(int step) {
    final n = widget.photos.length;
    setState(() => _i = (_i + step + n) % n);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // keep the photo inside the window: at most 900 wide, 62% of the height
    final width = math.min(900.0, math.min(size.width - 64, size.height * 0.62 * 1.5));
    final whiteButton = OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      side: const BorderSide(color: Colors.white),
    );

    return Dialog(
      backgroundColor: const Color(0xFF111111),
      insetPadding: const EdgeInsets.all(16),
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(-1),
          const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(1),
        },
        child: Focus(
          autofocus: true,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: width,
                    child: ShopImage(
                      url: widget.photos[_i],
                      label: '[Photo ${_i + 1}]',
                      aspectRatio: 3 / 2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      OutlinedButton(
                        style: whiteButton,
                        onPressed: () => _go(-1),
                        child: Text(context.tr('prev')),
                      ),
                      Text(
                        context
                            .tr('photo_n_of')
                            .replaceAll('{n}', '${_i + 1}')
                            .replaceAll('{m}', '${widget.photos.length}'),
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      OutlinedButton(
                        style: whiteButton,
                        onPressed: () => _go(1),
                        child: Text(context.tr('next')),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(context.tr('close')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
