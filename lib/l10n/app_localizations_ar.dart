// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'اطلب مسار';

  @override
  String get navCatalog => 'الكتالوج';

  @override
  String get navOrders => 'طلباتي';

  @override
  String get navAccount => 'حسابي';

  @override
  String get navLogin => 'تسجيل الدخول';

  @override
  String get navLanguage => 'English';

  @override
  String get navLogout => 'تسجيل الخروج';

  @override
  String get cartTooltip => 'السلة';

  @override
  String get cartTitle => 'سلتي';

  @override
  String get cartEmpty => 'سلتك فارغة';

  @override
  String get cartSubtotal => 'المجموع الفرعي';

  @override
  String get cartDelivery => 'التوصيل';

  @override
  String get cartVat => 'ضريبة القيمة المضافة';

  @override
  String get cartTotal => 'الإجمالي';

  @override
  String cartCheckout(String amount) {
    return 'إتمام الطلب ($amount)';
  }

  @override
  String get cartOrderPlaced => 'تم إرسال طلبك';

  @override
  String get cartSignInRequired => 'سجّل الدخول أولاً لإتمام الطلب';

  @override
  String get catalogEmpty => 'لا توجد أصناف بعد';

  @override
  String get catalogOther => 'منتجات أخرى';

  @override
  String get productOutOfStock => 'غير متوفر حالياً';

  @override
  String get ordersEmpty => 'لا توجد طلبات بعد';

  @override
  String get ordersSignInPrompt => 'سجّل الدخول لعرض طلباتك';

  @override
  String orderNumber(String id) {
    return 'طلب #$id';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String loginPreviewNotice(String phone, String password) {
    return 'نسخة معاينة: سجّل الدخول برقم $phone وكلمة المرور $password.';
  }

  @override
  String get loginPhoneLabel => 'رقم الجوال';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get signUpTitle => 'إنشاء حساب';

  @override
  String get signUpSuccess => 'تم إنشاء حسابك';

  @override
  String get goToSignUp => 'ليس لديك حساب؟ أنشئ حساباً';

  @override
  String get goToLogin => 'لديك حساب؟ سجّل الدخول';

  @override
  String get passwordShow => 'إظهار كلمة المرور';

  @override
  String get passwordHide => 'إخفاء كلمة المرور';

  @override
  String get authInvalidPhone => 'اكتب رقم جوال صحيحاً مثل 05XXXXXXXX';

  @override
  String get authInvalidCredentials => 'رقم الجوال أو كلمة المرور غير صحيحة';

  @override
  String get authAlreadyRegistered =>
      'هذا الرقم مسجّل، سجّل الدخول بكلمة المرور';

  @override
  String get authWeakPassword =>
      'كلمة المرور قصيرة، استخدم 6 أحرف أو أرقام على الأقل';

  @override
  String get authConfirmationRequired => 'تعذّر تفعيل الحساب، تواصل مع الدعم';

  @override
  String get authRateLimited => 'محاولات كثيرة، انتظر قليلاً ثم حاول مجدداً';

  @override
  String get authUnknownError => 'تعذّر الاتصال، تحقق من الإنترنت وحاول مجدداً';

  @override
  String get loginSuccess => 'تم تسجيل الدخول';

  @override
  String get accountTitle => 'حسابي';

  @override
  String accountSignedInAs(String phone) {
    return 'مسجّل الدخول برقم $phone';
  }

  @override
  String get accountLoggedOut => 'تم تسجيل الخروج';

  @override
  String get slogan => 'مواد البناء، التوصيل، والتركيب في طلب واحد';

  @override
  String get statusOpenCart => 'سلة مفتوحة';

  @override
  String get statusAwaitingPayment => 'بانتظار الدفع';

  @override
  String get statusConfirmed => 'مؤكد';

  @override
  String get statusPreparing => 'قيد التجهيز';

  @override
  String get statusOutForDelivery => 'خرج للتوصيل';

  @override
  String get statusDelivered => 'تم التسليم';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusCancelled => 'ملغي';

  @override
  String get statusRefunded => 'مسترد المبلغ';
}
