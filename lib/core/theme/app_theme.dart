import 'package:material_ui/material_ui.dart';

/// هوية "اطلب مسار": أزرق غامق من الشعار، مع أبيض وأسود، ورمادي الشعار
/// كلون ثانوي. أحمر محفوظ فقط للأخطاء والتنبيهات. مُعرَّفة مرة واحدة هنا
/// لا داخل كل Widget.
class AppColors {
  const AppColors._();

  static const navy = Color(0xFF132A4A);
  static const gray = Color(0xFF6A747E);
  static const red = Color(0xFFB93015);
  static const ink = Color(0xFF0E1116);
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.navy,
      primary: AppColors.navy,
      secondary: AppColors.gray,
      error: AppColors.red,
      brightness: Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      // أضف خط عربي (مثل Cairo أو IBM Plex Sans Arabic) في pubspec.yaml
      // تحت fonts:، ثم فعّله هنا بـ fontFamily: 'Cairo'.
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
