import 'package:flutter/material.dart';

import '../services/session_service.dart';
import '../settings/app_settings.dart';

/// Wraps the whole app. Shows the "Session timed out" popup on top of the
/// page while the visitor is idle.
class SessionGate extends StatelessWidget {
  const SessionGate({super.key, required this.child});

  final Widget child; // the website

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: sessionService, // rebuilds when isIdle changes
      builder: (context, _) {
        return Stack(
          fit: StackFit.expand,
          children: [
            child,
            if (sessionService.isIdle) const _TimeoutPopup(),
          ],
        );
      },
    );
  }
}

class _TimeoutPopup extends StatelessWidget {
  const _TimeoutPopup();

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // dark layer that blocks clicks on the page behind
          const ModalBarrier(color: Colors.black54, dismissible: false),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                margin: const EdgeInsets.all(24),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr('session_title'),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.tr('session_body'),
                        style: const TextStyle(fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton(
                          autofocus: true,
                          onPressed: sessionService.resume,
                          child: Text(context.tr('continue')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
