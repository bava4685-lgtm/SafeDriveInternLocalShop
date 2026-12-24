import '../models/shop.dart';
import '../settings/strings.dart';

class OpenHours {
  static bool isOpenNow(Shop shop, [DateTime? now]) {
    final t = now ?? DateTime.now();
    final h = shop.hoursFor(t);
    if (h == null) return false;
    final m = t.hour * 60 + t.minute;
    return m >= h.openMinute && m < h.closeMinute;
  }

  /// "08:00" -> "8:00 AM"
  static String formatTime(String hhmm) {
    final parts = hhmm.split(':');
    final h = int.parse(parts[0]);
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return '$h12:${parts[1]} ${h < 12 ? 'AM' : 'PM'}';
  }

  /// The words for the Open now / Closed label, in English or Tamil.
  static String statusText(Shop shop, {required bool tamil, DateTime? now}) {
    final t = now ?? DateTime.now();
    final today = shop.hoursFor(t);
    final minutes = t.hour * 60 + t.minute;

    if (today != null &&
        minutes >= today.openMinute &&
        minutes < today.closeMinute) {
      return Strings.format('open_now', {'time': formatTime(today.close)},
          tamil: tamil);
    }

    String closedOpens(String when) =>
        Strings.format('closed_opens', {'when': when}, tamil: tamil);

    // Closed now, but opens later today
    if (today != null && minutes < today.openMinute) {
      return closedOpens(Strings.format(
          'when_today', {'time': formatTime(today.open)},
          tamil: tamil));
    }

    // Find the next day the shop opens
    for (var i = 1; i <= 7; i++) {
      final d = t.add(Duration(days: i));
      final h = shop.hoursFor(d);
      if (h == null) continue;
      final time = formatTime(h.open);
      if (i == 1) {
        return closedOpens(
            Strings.format('when_tomorrow', {'time': time}, tamil: tamil));
      }
      final day = Strings.get('d_${Shop.dayKeys[d.weekday - 1]}', tamil: tamil);
      return closedOpens(
          Strings.format('when_day', {'day': day, 'time': time}, tamil: tamil));
    }
    return Strings.get('closed_always', tamil: tamil);
  }
}
