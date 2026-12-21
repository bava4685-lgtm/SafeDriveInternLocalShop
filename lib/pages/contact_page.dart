import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';
import '../utils/open_hours.dart';
import '../widgets/page_container.dart';
import '../widgets/pill.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 800;

    // Left side: the message form (validation and sending come later)
    final form = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Contact us', style: AppTheme.pageTitle),
        const SizedBox(height: 20),
        const _Field(label: 'Name'),
        const _Field(label: 'Phone', keyboardType: TextInputType.phone),
        const _Field(label: 'Message', maxLines: 5),
        FilledButton(onPressed: () {}, child: const Text('Send message')),
      ],
    );

    // Right side: call, WhatsApp, status, address, hours
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () =>
                  launchUrl(Uri(scheme: 'tel', path: ShopInfo.phoneDial)),
              child: const Text('Call us'),
            ),
            OutlinedButton(onPressed: () {}, child: const Text('WhatsApp')),
          ],
        ),
        const SizedBox(height: 16),
        Pill(text: OpenHours.statusText()),
        const SizedBox(height: 20),
        const _InfoBlock(title: 'Address', lines: [ShopInfo.address]),
        const SizedBox(height: 16),
        const _InfoBlock(title: 'Phone', lines: [ShopInfo.phone]),
        const SizedBox(height: 16),
        const _InfoBlock(
          title: 'Opening hours',
          lines: [
            'Mon to Sat: ${ShopInfo.monSatHours}',
            'Sun: ${ShopInfo.sunHours}',
          ],
        ),
      ],
    );

    return PageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isNarrow) ...[
            form,
            const SizedBox(height: 32),
            info,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: form),
                const SizedBox(width: 56),
                Expanded(child: info),
              ],
            ),
          const SizedBox(height: 40),
          const Text('Find us', style: AppTheme.sectionTitle),
          const SizedBox(height: 16),
          const _MapBox(),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, this.maxLines = 1, this.keyboardType});

  final String label;
  final int maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(maxLines: maxLines, keyboardType: keyboardType),
        ],
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.title, required this.lines});

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        for (final line in lines)
          Text(line, style: const TextStyle(fontSize: 16, height: 1.5)),
      ],
    );
  }
}

/// Map section at the bottom. It opens the shop address in Google Maps.
class _MapBox extends StatelessWidget {
  const _MapBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        color: AppTheme.tile,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.location_on_outlined,
                size: 40, color: AppTheme.accent),
            const SizedBox(height: 8),
            const Text(ShopInfo.address, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => launchUrl(
                Uri.https('www.google.com', '/maps/search/', {
                  'api': '1',
                  'query': ShopInfo.address,
                }),
              ),
              child: const Text('Open in Google Maps'),
            ),
          ],
        ),
      ),
    );
  }
}
