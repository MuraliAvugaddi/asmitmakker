/// ---------------------------------------------------------------
///  STUDIO DETAILS — edit these before going live.
///  Every phone / WhatsApp / email / Instagram link on the site
///  (and the booking form) reads from here.
/// ---------------------------------------------------------------
class SiteConfig {
  /// Country code + number, digits only. Example: '919876543210'
  static const whatsapp = '917354344446';

  /// How the phone number is shown on the page.
  static const phoneDisplay = '+91 73543 44446';

  static const email = 'hello@asmitmakkar.com';

  /// Full Instagram profile URL.
  static const instagram = 'https://instagram.com/';

  static String whatsappLink([String? message]) {
    final text = Uri.encodeComponent(message ??
        "Hello Asmit Makkar studio, I'd like to know more about a bespoke piece.");
    return 'https://wa.me/$whatsapp?text=$text';
  }
}
