// lib/services/session_service.dart
//
// Watches whether the visitor is still using the website.
//  - Tab is open and in front : idle after 3 minutes without activity
//  - Tab is in the background : idle after 10 minutes
// When the visitor is idle, `isIdle` becomes true and a popup appears
// (see widgets/session_gate.dart). Tapping Continue calls resume().

import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

class SessionService extends ChangeNotifier {
  SessionService({
    this.idleAfter = const Duration(minutes: 3),
    this.hiddenIdleAfter = const Duration(minutes: 10),
  });

  /// To test quickly, make these short, for example Duration(seconds: 10).
  final Duration idleAfter; // tab open and in front
  final Duration hiddenIdleAfter; // tab open but in the background

  bool _isIdle = false;
  bool get isIdle => _isIdle;

  Timer? _timer;
  DateTime _lastActivity = DateTime.now();
  DateTime? _hiddenAt; // when the tab went to the background
  bool _started = false;

  /// Call once from main().
  void start() {
    if (_started) return;
    _started = true;

    // Any of these means the visitor is still here.
    final onActivity = ((web.Event _) => _onActivity()).toJS;
    for (final type in const [
      'mousemove',
      'mousedown',
      'keydown',
      'touchstart',
      'wheel',
      'scroll',
      'click',
    ]) {
      web.window.addEventListener(type, onActivity);
    }

    // The visitor switched to another tab, or came back.
    web.document.addEventListener(
      'visibilitychange',
      ((web.Event _) => _onVisibilityChange()).toJS,
    );

    _arm(idleAfter);
  }

  void _onActivity() {
    // While idle, only the Continue button can end the timeout.
    if (_isIdle || _hiddenAt != null) return;

    // mousemove fires many times a second, so check at most once a second.
    final now = DateTime.now();
    if (now.difference(_lastActivity) < const Duration(seconds: 1)) return;
    _lastActivity = now;

    _arm(idleAfter); // restart the countdown
  }

  void _onVisibilityChange() {
    if (web.document.hidden) {
      // Went to the background: use the longer limit.
      _hiddenAt = DateTime.now();
      if (!_isIdle) _arm(hiddenIdleAfter);
    } else {
      // Came back to the tab.
      final away = _hiddenAt == null
          ? Duration.zero
          : DateTime.now().difference(_hiddenAt!);
      _hiddenAt = null;
      if (_isIdle) return;

      if (away >= hiddenIdleAfter) {
        _goIdle(); // was away too long
      } else {
        _lastActivity = DateTime.now();
        _arm(idleAfter); // coming back counts as activity
      }
    }
  }

  void _arm(Duration after) {
    _timer?.cancel();
    _timer = Timer(after, _goIdle);
  }

  void _goIdle() {
    _timer?.cancel();
    if (_isIdle) return;
    _isIdle = true;
    notifyListeners(); // the popup appears
  }

  /// Called by the Continue button.
  void resume() {
    if (!_isIdle) return;
    _isIdle = false;
    _lastActivity = DateTime.now();
    _arm(idleAfter);
    notifyListeners(); // the popup closes
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// One shared instance for the whole app.
final sessionService = SessionService();
