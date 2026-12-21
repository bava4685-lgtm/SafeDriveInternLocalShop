class OpenHours {
  static const int openMinute = 8 * 60; // 8:00 AM, in minutes from midnight
  static const int closeMinute = 20 * 60; // 8:00 PM

  static bool isOpenNow([DateTime? now]) {
    final t = now ?? DateTime.now();
    final minutes = t.hour * 60 + t.minute;
    return minutes >= openMinute && minutes < closeMinute;
  }

  static String statusText([DateTime? now]) {
    return isOpenNow(now)
        ? 'Open now · closes 8:00 PM'
        : 'Closed · opens 8:00 AM';
  }
}
