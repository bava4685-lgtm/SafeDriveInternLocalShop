import 'package:url_launcher/url_launcher.dart';

/// Opens a link in a new browser tab (WhatsApp, social pages, maps).
Future<void> openNewTab(Uri uri) => launchUrl(uri, webOnlyWindowName: '_blank');

/// Opens a link in this tab (tel: links open the phone's dialer).
Future<void> openSameTab(Uri uri) => launchUrl(uri, webOnlyWindowName: '_self');

Uri telUri(String dial) => Uri(scheme: 'tel', path: dial);

/// https://wa.me/919876543210 (with an optional ready-typed message)
Uri whatsappUri(String number, [String? text]) => Uri.https(
      'wa.me',
      '/$number',
      text == null ? null : {'text': text},
    );

Uri mapsSearchUri(String address) => Uri.https(
      'www.google.com',
      '/maps/search/',
      {'api': '1', 'query': address},
    );
