/// الدخول برقم الجوال وكلمة المرور دون رسائل SMS: يُحوَّل الرقم إلى إيميل
/// داخلي يُستخدم معرّفاً للحساب في Supabase Auth فقط، ولا يراه العميل.
///
/// النطاق ينتهي بـ .invalid المحجوز (RFC 2606) فلا يملكه أحد، ولا يمكن أن
/// تصل رسالة إلى شخص غريب. لا تغيّره بعد الإطلاق: الحسابات القائمة مرتبطة به.
const _emailDomain = 'phone.talabmasar.invalid';

/// يوحّد رقم الجوال السعودي إلى الصيغة 9665XXXXXXXX، أو null إن لم يكن
/// صالحاً. يقبل 05… و5… و+966… و00966…، والأرقام العربية، والمسافات.
String? normalizeSaudiPhone(String input) {
  final latin = input.replaceAllMapped(
    RegExp('[٠-٩]'),
    (m) => (m[0]!.codeUnitAt(0) - 0x0660).toString(),
  );
  final compact = latin.replaceAll(RegExp(r'[\s\-()\u200e\u200f]'), '');
  final match = RegExp(r'^(?:\+966|00966|966|0)?(5\d{8})$').firstMatch(compact);
  return match == null ? null : '966${match[1]}';
}

String phoneToEmail(String normalizedPhone) => '$normalizedPhone@$_emailDomain';

/// يستخرج الرقم بصيغته المحلية (05XXXXXXXX) من الإيميل الداخلي.
String? emailToLocalPhone(String? email) {
  if (email == null || !email.endsWith('@$_emailDomain')) {
    return null;
  }
  return '0${email.split('@').first.substring(3)}';
}
