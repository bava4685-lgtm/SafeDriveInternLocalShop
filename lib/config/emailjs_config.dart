/// EmailJS settings. Fill these three values after you set up EmailJS.
/// See README.md, section "Set up the contact form".
/// The public key is meant to be public, it is safe in the website code.
/// Never put a private key or a password here.
class EmailJsConfig {
  static const serviceId = 'service_s43jfrh';
  static const templateId = 'template_ff11mm5';
  static const publicKey = 'UvgtlvZUUDujiWBTq';

  static bool get isReady =>
      !serviceId.startsWith('YOUR_') &&
      !templateId.startsWith('YOUR_') &&
      !publicKey.startsWith('YOUR_');
}
