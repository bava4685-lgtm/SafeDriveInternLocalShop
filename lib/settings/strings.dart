/// All fixed website words, in English and Tamil.
/// Product names, descriptions, the shop story and the address are not here.
/// They come from the owner's data and stay as the owner typed them.
class Strings {
  static String get(String key, {required bool tamil}) {
    final words = _t[key];
    if (words == null) return key; // missing key shows the key, easy to spot
    return tamil ? words[1] : words[0];
  }

  static bool has(String key) => _t.containsKey(key);

  /// Puts values in place of {name} markers, for example {time}.
  static String format(String key, Map<String, String> values,
      {required bool tamil}) {
    var text = get(key, tamil: tamil);
    values.forEach((name, value) {
      text = text.replaceAll('{$name}', value);
    });
    return text;
  }

  // key: [English, Tamil]
  static const Map<String, List<String>> _t = {
    // header
    'nav_home': ['Home', 'முகப்பு'],
    'nav_about': ['About', 'எங்களைப் பற்றி'],
    'nav_products': ['Products', 'பொருட்கள்'],
    'nav_contact': ['Contact', 'தொடர்புக்கு'],
    'dark_mode': ['Dark mode', 'இருண்ட பயன்முறை'],
    'light_mode': ['Light mode', 'ஒளி பயன்முறை'],
    // open or closed
    // open or closed
    'open_now': ['Open now · closes {time}', 'இப்போது திறந்திருக்கிறது · {time}-க்கு மூடப்படும்'],
    'closed_opens': ['Closed · opens {when}', 'மூடப்பட்டுள்ளது · {when} திறக்கும்'],
    'closed_always': ['Closed', 'மூடப்பட்டுள்ளது'],
    'when_today': ['today {time}', 'இன்று {time}'],
    'when_tomorrow': ['tomorrow {time}', 'நாளை {time}'],
    'when_day': ['{day} {time}', '{day} {time}'],
    'closed': ['Closed', 'மூடப்பட்டுள்ளது'],
    'to': ['to', 'முதல்'],
    'd_mon': ['Mon', 'திங்கள்'],
    'd_tue': ['Tue', 'செவ்வாய்'],
    'd_wed': ['Wed', 'புதன்'],
    'd_thu': ['Thu', 'வியாழன்'],
    'd_fri': ['Fri', 'வெள்ளி'],
    'd_sat': ['Sat', 'சனி'],
    'd_sun': ['Sun', 'ஞாயிறு'],
    'cat_Sweets': ['Sweets', 'இனிப்புகள்'],
    // loading and errors
    'loading': ['Loading...', 'ஏற்றுகிறது...'],
    'load_error': ['The shop information could not be loaded. Please check your internet and try again.', 'கடை தகவலை ஏற்ற முடியவில்லை. இணையத்தைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.'],
    'retry': ['Try again', 'மீண்டும் முயற்சி'],
    // contact form
    'err_name': ['Please enter your name.', 'உங்கள் பெயரை உள்ளிடவும்.'],
    'err_phone': ['Enter a valid 10-digit phone number.', 'சரியான 10 இலக்க தொலைபேசி எண்ணை உள்ளிடவும்.'],
    'err_message': ['Please write a message.', 'செய்தியை எழுதவும்.'],
    'sending': ['Sending...', 'அனுப்புகிறது...'],
    'sent_ok': ['Thank you! Your message has been sent. We will reply soon.', 'நன்றி! உங்கள் செய்தி அனுப்பப்பட்டது. விரைவில் பதிலளிப்போம்.'],
    'sent_fail': ['Sorry, the message could not be sent. Please try again, or call us.', 'மன்னிக்கவும், செய்தியை அனுப்ப முடியவில்லை. மீண்டும் முயற்சிக்கவும், அல்லது எங்களை அழைக்கவும்.'],
    'form_not_ready': ['The contact form is not set up yet. Please call us or message us on WhatsApp.', 'தொடர்பு படிவம் இன்னும் அமைக்கப்படவில்லை. எங்களை அழைக்கவும் அல்லது WhatsApp-இல் செய்தி அனுப்பவும்.'],
    // photo viewer
    'prev': ['Previous', 'முந்தையது'],
    'next': ['Next', 'அடுத்தது'],
    'close': ['Close', 'மூடு'],
    'photo_n_of': ['Photo {n} of {m}', 'புகைப்படம் {n} / {m}'],
    'map_title': ['Map of the shop', 'கடையின் வரைபடம்'],
    // home
    'feat_title': ['Featured products', 'சிறப்புப் பொருட்கள்'],
    'view_products': ['View products', 'பொருட்களைப் பார்க்க'],
    'call_us': ['Call us', 'எங்களை அழைக்க'],
    // about
    'about_title': ['Our story', 'எங்கள் கதை'],
    'photos': ['Photos', 'புகைப்படங்கள்'],
    'tap_photo': ['Tap a photo to view it full screen.', 'முழுத்திரையில் பார்க்க ஒரு புகைப்படத்தைத் தொடவும்.'],
    // products
    'products_title': ['Products', 'பொருட்கள்'],
    'search_label': ['Search by name', 'பெயரால் தேடு'],
    'search_hint': ['Product name', 'பொருளின் பெயர்'],
    'category': ['Category', 'வகை'],
    'sort_label': ['Sort by price', 'விலைப்படி வரிசைப்படுத்து'],
    'low_high': ['Low to high', 'குறைவு முதல் அதிகம்'],
    'high_low': ['High to low', 'அதிகம் முதல் குறைவு'],
    'saved_items': ['Saved items', 'சேமித்தவை'],
    'show_saved': ['Show saved only', 'சேமித்தவை மட்டும் காட்டு'],
    'show_all': ['Show all products', 'எல்லாப் பொருட்களையும் காட்டு'],
    'showing_n': ['Showing {n} products', '{n} பொருட்கள் காட்டப்படுகின்றன'],
    'no_results': ['No products found.', 'பொருட்கள் எதுவும் கிடைக்கவில்லை.'],
    'no_saved': ['You have not saved any products yet.', 'நீங்கள் இன்னும் எந்தப் பொருளையும் சேமிக்கவில்லை.'],
    'clear_filters': ['Clear filters', 'வடிகட்டிகளை நீக்கு'],
    'cat_All': ['All', 'அனைத்தும்'],
    'cat_Cakes': ['Cakes', 'கேக்குகள்'],
    'cat_Breads': ['Breads', 'ரொட்டிகள்'],
    'cat_Cookies': ['Cookies', 'குக்கீகள்'],
    'cat_Snacks': ['Snacks', 'தின்பண்டங்கள்'],
    'in_stock': ['In stock', 'கையிருப்பில் உள்ளது'],
    'out_stock': ['Out of stock', 'கையிருப்பில் இல்லை'],
    'save': ['Save', 'சேமி'],
    'saved': ['Saved', 'சேமிக்கப்பட்டது'],
    // product page
    'back_products': ['Back to products', 'பொருட்களுக்குத் திரும்பு'],
    'not_found_product': ['Product not found', 'பொருள் கிடைக்கவில்லை'],
    'ask_whatsapp': ['Ask on WhatsApp', 'WhatsApp-இல் கேளுங்கள்'],
    // contact
    'contact_title': ['Contact us', 'எங்களைத் தொடர்பு கொள்ள'],
    'name': ['Name', 'பெயர்'],
    'phone': ['Phone', 'தொலைபேசி'],
    'message': ['Message', 'செய்தி'],
    'send_message': ['Send message', 'செய்தி அனுப்பு'],
    'whatsapp': ['WhatsApp', 'WhatsApp'],
    'address': ['Address', 'முகவரி'],
    'hours': ['Opening hours', 'திறந்திருக்கும் நேரம்'],
    'mon_sat': ['Mon to Sat', 'திங்கள் முதல் சனி வரை'],
    'sun': ['Sun', 'ஞாயிறு'],
    'find_us': ['Find us', 'எங்களைக் கண்டறிக'],
    'open_maps': ['Open in Google Maps', 'Google Maps-இல் திற'],
    // 404
    'page_not_found': ['Page not found', 'பக்கம் கிடைக்கவில்லை'],
    'link_wrong': ['The link may be wrong, or the page may have moved.', 'இணைப்பு தவறாக இருக்கலாம், அல்லது பக்கம் இடம் மாறியிருக்கலாம்.'],
    'go_home': ['Go to home', 'முகப்புக்குச் செல்'],
    // session popup
    'session_title': ['Session timed out', 'அமர்வு முடிந்தது'],
    'session_body': ['You were away for a while. Tap Continue to keep using the website.', 'நீங்கள் சிறிது நேரம் இல்லை. இணையதளத்தைத் தொடர்ந்து பயன்படுத்த "தொடர்க" என்பதைத் தொடவும்.'],
    'continue': ['Continue', 'தொடர்க'],
  };
}
