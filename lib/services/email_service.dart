import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/emailjs_config.dart';

enum SendResult { ok, notConfigured, failed }

/// Sends the contact form to the shop owner through EmailJS.
class EmailService {
  static final _url = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');

  static Future<SendResult> send({
    required String name,
    required String phone,
    required String message,
  }) async {
    if (!EmailJsConfig.isReady) return SendResult.notConfigured;
    try {
      final res = await http
          .post(
            _url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'service_id': EmailJsConfig.serviceId,
              'template_id': EmailJsConfig.templateId,
              'user_id': EmailJsConfig.publicKey,
              // these names must match {{from_name}} {{phone}} {{message}}
              // in your EmailJS template
              'template_params': {
                'from_name': name,
                'phone': phone,
                'message': message,
              },
            }),
          )
          .timeout(const Duration(seconds: 20));
      return res.statusCode == 200 ? SendResult.ok : SendResult.failed;
    } catch (_) {
      return SendResult.failed;
    }
  }
}
