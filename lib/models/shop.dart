/// Opening and closing time of one day, like "08:00" and "20:00".
class DayHours {
  const DayHours(this.open, this.close);

  final String open;
  final String close;

  int get openMinute => _minutes(open);
  int get closeMinute => _minutes(close);

  static int _minutes(String t) {
    final parts = t.split(':');
    return int.parse(parts[0]) * 60 + int.parse(parts[1]);
  }
}

class SocialLink {
  const SocialLink(this.platform, this.url);

  final String platform;
  final String url;
}

/// The shop details, exactly as in shop.json.
class Shop {
  const Shop({
    required this.name,
    required this.logo,
    required this.heroImage,
    required this.tagline,
    required this.story,
    required this.address,
    required this.phone,
    required this.whatsapp,
    required this.photos,
    required this.socialLinks,
    required this.hours,
  });

  final String name;
  final String logo;
  final String heroImage;
  final String tagline;
  final List<String> story;
  final String address;
  final String phone;
  final String whatsapp; // digits with country code, like 919876543210
  final List<String> photos;
  final List<SocialLink> socialLinks;
  final Map<String, DayHours?> hours; // null = closed all day

  static const dayKeys = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];

  /// The number for the tel: link (digits and +).
  String get phoneDial => phone.replaceAll(RegExp(r'[^0-9+]'), '');

  DayHours? hoursFor(DateTime t) => hours[dayKeys[t.weekday - 1]];

  factory Shop.fromJson(Map<String, dynamic> j) {
    final hoursJson = (j['hours'] as Map?) ?? const {};
    final hours = <String, DayHours?>{};
    for (final d in dayKeys) {
      final h = hoursJson[d];
      hours[d] = h is Map
          ? DayHours(h['open'] as String, h['close'] as String)
          : null;
    }
    return Shop(
      name: (j['name'] as String).trim(),
      logo: ((j['logo'] as String?) ?? '').trim(),
      heroImage: ((j['heroImage'] as String?) ?? '').trim(),
      tagline: ((j['tagline'] as String?) ?? '').trim(),
      story: [for (final s in (j['story'] as List?) ?? const []) '$s'],
      address: ((j['address'] as String?) ?? '').trim(),
      phone: ((j['phone'] as String?) ?? '').trim(),
      whatsapp: ((j['whatsapp'] as String?) ?? '')
          .replaceAll(RegExp(r'[^0-9]'), ''),
      photos: [for (final p in (j['photos'] as List?) ?? const []) '$p'],
      socialLinks: [
        for (final l in (j['socialLinks'] as List?) ?? const [])
          SocialLink('${l['platform']}', '${l['url']}'),
      ],
      hours: hours,
    );
  }
}
