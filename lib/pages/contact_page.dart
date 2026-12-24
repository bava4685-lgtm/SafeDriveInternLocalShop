import 'package:flutter/material.dart';

import '../models/shop.dart';
import '../services/email_service.dart';
import '../services/shop_data.dart';
import '../settings/app_settings.dart';
import '../theme/app_theme.dart';
import '../utils/links.dart';
import '../utils/open_hours.dart';
import '../widgets/map_embed.dart';
import '../widgets/page_container.dart';
import '../widgets/pill.dart';

enum _FormStatus { idle, sending, ok, failed, notReady }

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  _FormStatus _status = _FormStatus.idle;

  // 10 digits starting with 6 to 9, with an optional +91, 91 or 0 in front
  static final _phonePattern = RegExp(r'^(?:\+?91|0)?[6-9]\d{9}$');

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  String? _checkName(String? v) =>
      (v == null || v.trim().length < 2) ? context.tr('err_name') : null;

  String? _checkPhone(String? v) {
    final digits = (v ?? '').replaceAll(RegExp(r'[\s\-()]'), '');
    return _phonePattern.hasMatch(digits) ? null : context.tr('err_phone');
  }

  String? _checkMessage(String? v) =>
      (v == null || v.trim().isEmpty) ? context.tr('err_message') : null;

  Future<void> _submit() async {
    if (_status == _FormStatus.sending) return; // no double sending
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _status = _FormStatus.sending);
    final result = await EmailService.send(
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      message: _message.text.trim(),
    );
    if (!mounted) return;

    setState(() {
      switch (result) {
        case SendResult.ok:
          _status = _FormStatus.ok;
          _formKey.currentState?.reset(); // clears the three fields
        case SendResult.notConfigured:
          _status = _FormStatus.notReady;
        case SendResult.failed:
          _status = _FormStatus.failed; // the typed text stays, so retry is easy
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 800;
    final shop = context.data.shop!;

    final form = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('contact_title'), style: AppTheme.pageTitle),
          const SizedBox(height: 24),
          _LabeledField(
            label: context.tr('name'),
            controller: _name,
            validator: _checkName,
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: 16),
          _LabeledField(
            label: context.tr('phone'),
            controller: _phone,
            validator: _checkPhone,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          _LabeledField(
            label: context.tr('message'),
            controller: _message,
            validator: _checkMessage,
            keyboardType: TextInputType.multiline,
            maxLines: 5,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _status == _FormStatus.sending ? null : _submit,
            child: Text(context.tr(
                _status == _FormStatus.sending ? 'sending' : 'send_message')),
          ),
          _StatusMessage(status: _status),
        ],
      ),
    );

    final info = _InfoColumn(shop: shop);

    return PageContainer(
      child: isNarrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [form, const SizedBox(height: 40), info],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 11, child: form),
                const SizedBox(width: 56),
                Expanded(flex: 10, child: info),
              ],
            ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  const _StatusMessage({required this.status});

  final _FormStatus status;

  @override
  Widget build(BuildContext context) {
    final key = switch (status) {
      _FormStatus.ok => 'sent_ok',
      _FormStatus.failed => 'sent_fail',
      _FormStatus.notReady => 'form_not_ready',
      _ => '',
    };
    if (key.isEmpty) return const SizedBox.shrink();

    return Semantics(
      liveRegion: true, // screen readers read it out when it appears
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.tileColor,
          border: Border.all(color: context.inkColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(context.tr(key), style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.controller,
    required this.validator,
    this.keyboardType,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          maxLines: maxLines,
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ],
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required this.shop});

  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final tamil = context.settings.isTamil;
    final toWord = context.tr('to');

    String dayLine(String key) {
      final day = context.tr('d_$key');
      final h = shop.hours[key];
      if (h == null) return '$day: ${context.tr('closed')}';
      final from = OpenHours.formatTime(h.open);
      final until = OpenHours.formatTime(h.close);
      return '$day: $from $toWord $until';
    }

    final hoursLines = [for (final key in Shop.dayKeys) dayLine(key)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: () => openSameTab(telUri(shop.phoneDial)),
              child: Text(context.tr('call_us')),
            ),
            OutlinedButton(
              onPressed: () => openNewTab(whatsappUri(shop.whatsapp)),
              child: Text(context.tr('whatsapp')),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Pill(text: OpenHours.statusText(shop, tamil: tamil)),
        const SizedBox(height: 20),
        _InfoBlock(title: context.tr('address'), lines: [shop.address]),
        const SizedBox(height: 16),
        _InfoBlock(title: context.tr('phone'), lines: [shop.phone]),
        const SizedBox(height: 16),
        _InfoBlock(title: context.tr('hours'), lines: hoursLines),
        const SizedBox(height: 28),
        Text(context.tr('find_us'), style: AppTheme.sectionTitle),
        const SizedBox(height: 12),
        MapEmbed(address: shop.address),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => openNewTab(mapsSearchUri(shop.address)),
          child: Text(context.tr('open_maps')),
        ),
      ],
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
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        for (final line in lines)
          Text(line, style: const TextStyle(fontSize: 16, height: 1.5)),
      ],
    );
  }
}
