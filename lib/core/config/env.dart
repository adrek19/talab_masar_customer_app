import 'package:flutter_dotenv/flutter_dotenv.dart';

/// نقطة واحدة لقراءة متغيرات البيئة، بدل نثر `dotenv.env['...']` في الكود.
/// القيم تأتي من ملف .env (غير مرفوع إلى GitHub، راجع .env.example).
class Env {
  const Env._();

  static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  /// false إن كان .env فارغاً أو لا يزال بقيم .env.example النموذجية
  /// (your-project وyour-anon-key، بأي حالة أحرف)، فيستخدم التطبيق عندها
  /// بيانات تجريبية محلية بدل محاولة الاتصال بخادم وهمي (راجع
  /// providers.dart). المقارنة بأحرف صغيرة لأن أسماء المضيفين لا تراعي
  /// حالة الأحرف، فقد تظهر your-project بأي شكل كتبها أحد في .env.
  static bool get isConfigured {
    final url = supabaseUrl.trim().toLowerCase();
    final key = supabaseAnonKey.trim().toLowerCase();
    return url.isNotEmpty &&
        key.isNotEmpty &&
        !url.contains('your-project') &&
        !key.contains('your-anon-key');
  }
}
