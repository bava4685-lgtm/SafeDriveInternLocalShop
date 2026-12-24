import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import '../settings/app_settings.dart';

/// A Google map inside the page (an iframe), showing the shop address.
/// It needs no API key. Under it the page also has an "Open in Google Maps"
/// button, in case the embedded map does not show.
class MapEmbed extends StatefulWidget {
  const MapEmbed({super.key, required this.address, this.height = 280});

  final String address;
  final double height;

  @override
  State<MapEmbed> createState() => _MapEmbedState();
}

class _MapEmbedState extends State<MapEmbed> {
  static final _registered = <String>{};
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'shop-map-${widget.address.hashCode}';
  }

  // Registered here, not in initState, because it reads the language.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_registered.add(_viewType)) {
      final address = widget.address;
      final title = context.tr('map_title');
      ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
        final frame = web.HTMLIFrameElement();
        frame.src =
            'https://www.google.com/maps?q=${Uri.encodeComponent(address)}&output=embed';
        frame.title = title;
        frame.style.border = '0';
        frame.style.width = '100%';
        frame.style.height = '100%';
        return frame;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: HtmlElementView(viewType: _viewType),
      ),
    );
  }
}
