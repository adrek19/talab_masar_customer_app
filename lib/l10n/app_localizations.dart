import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'اطلب مسار'**
  String get appTitle;

  /// No description provided for @navCatalog.
  ///
  /// In ar, this message translates to:
  /// **'الكتالوج'**
  String get navCatalog;

  /// No description provided for @navOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get navOrders;

  /// No description provided for @navAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navAccount;

  /// No description provided for @navLogin.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get navLogin;

  /// No description provided for @navLanguage.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get navLanguage;

  /// No description provided for @navLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get navLogout;

  /// No description provided for @cartTooltip.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get cartTooltip;

  /// No description provided for @cartTitle.
  ///
  /// In ar, this message translates to:
  /// **'سلتي'**
  String get cartTitle;

  /// No description provided for @cartEmpty.
  ///
  /// In ar, this message translates to:
  /// **'سلتك فارغة'**
  String get cartEmpty;

  /// No description provided for @cartSubtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع الفرعي'**
  String get cartSubtotal;

  /// No description provided for @cartDelivery.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل'**
  String get cartDelivery;

  /// No description provided for @cartVat.
  ///
  /// In ar, this message translates to:
  /// **'ضريبة القيمة المضافة'**
  String get cartVat;

  /// No description provided for @cartTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get cartTotal;

  /// No description provided for @cartCheckout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الطلب ({amount})'**
  String cartCheckout(String amount);

  /// No description provided for @cartOrderPlaced.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلبك'**
  String get cartOrderPlaced;

  /// No description provided for @cartSignInRequired.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول أولاً لإتمام الطلب'**
  String get cartSignInRequired;

  /// No description provided for @catalogEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أصناف بعد'**
  String get catalogEmpty;

  /// No description provided for @catalogOther.
  ///
  /// In ar, this message translates to:
  /// **'منتجات أخرى'**
  String get catalogOther;

  /// No description provided for @productOutOfStock.
  ///
  /// In ar, this message translates to:
  /// **'غير متوفر حالياً'**
  String get productOutOfStock;

  /// No description provided for @ordersEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات بعد'**
  String get ordersEmpty;

  /// No description provided for @ordersSignInPrompt.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لعرض طلباتك'**
  String get ordersSignInPrompt;

  /// No description provided for @orderNumber.
  ///
  /// In ar, this message translates to:
  /// **'طلب #{id}'**
  String orderNumber(String id);

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginTitle;

  /// No description provided for @loginPreviewNotice.
  ///
  /// In ar, this message translates to:
  /// **'نسخة معاينة: سجّل الدخول برقم {phone} وكلمة المرور {password}.'**
  String loginPreviewNotice(String phone, String password);

  /// No description provided for @loginPhoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get loginPhoneLabel;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get loginPasswordLabel;

  /// No description provided for @signUpTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signUpTitle;

  /// No description provided for @signUpSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك'**
  String get signUpSuccess;

  /// No description provided for @goToSignUp.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟ أنشئ حساباً'**
  String get goToSignUp;

  /// No description provided for @goToLogin.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب؟ سجّل الدخول'**
  String get goToLogin;

  /// No description provided for @passwordShow.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get passwordShow;

  /// No description provided for @passwordHide.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get passwordHide;

  /// No description provided for @authInvalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقم جوال صحيحاً مثل 05XXXXXXXX'**
  String get authInvalidPhone;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال أو كلمة المرور غير صحيحة'**
  String get authInvalidCredentials;

  /// No description provided for @authAlreadyRegistered.
  ///
  /// In ar, this message translates to:
  /// **'هذا الرقم مسجّل، سجّل الدخول بكلمة المرور'**
  String get authAlreadyRegistered;

  /// No description provided for @authWeakPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور قصيرة، استخدم 6 أحرف أو أرقام على الأقل'**
  String get authWeakPassword;

  /// No description provided for @authConfirmationRequired.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تفعيل الحساب، تواصل مع الدعم'**
  String get authConfirmationRequired;

  /// No description provided for @authRateLimited.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة، انتظر قليلاً ثم حاول مجدداً'**
  String get authRateLimited;

  /// No description provided for @authUnknownError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال، تحقق من الإنترنت وحاول مجدداً'**
  String get authUnknownError;

  /// No description provided for @loginSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول'**
  String get loginSuccess;

  /// No description provided for @accountTitle.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get accountTitle;

  /// No description provided for @accountSignedInAs.
  ///
  /// In ar, this message translates to:
  /// **'مسجّل الدخول برقم {phone}'**
  String accountSignedInAs(String phone);

  /// No description provided for @accountLoggedOut.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الخروج'**
  String get accountLoggedOut;

  /// No description provided for @slogan.
  ///
  /// In ar, this message translates to:
  /// **'مواد البناء، التوصيل، والتركيب في طلب واحد'**
  String get slogan;

  /// No description provided for @statusOpenCart.
  ///
  /// In ar, this message translates to:
  /// **'سلة مفتوحة'**
  String get statusOpenCart;

  /// No description provided for @statusAwaitingPayment.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار الدفع'**
  String get statusAwaitingPayment;

  /// No description provided for @statusConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'مؤكد'**
  String get statusConfirmed;

  /// No description provided for @statusPreparing.
  ///
  /// In ar, this message translates to:
  /// **'قيد التجهيز'**
  String get statusPreparing;

  /// No description provided for @statusOutForDelivery.
  ///
  /// In ar, this message translates to:
  /// **'خرج للتوصيل'**
  String get statusOutForDelivery;

  /// No description provided for @statusDelivered.
  ///
  /// In ar, this message translates to:
  /// **'تم التسليم'**
  String get statusDelivered;

  /// No description provided for @statusCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get statusCancelled;

  /// No description provided for @statusRefunded.
  ///
  /// In ar, this message translates to:
  /// **'مسترد المبلغ'**
  String get statusRefunded;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
