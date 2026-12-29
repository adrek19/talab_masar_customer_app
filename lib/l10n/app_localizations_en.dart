// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Otlob Masar';

  @override
  String get navCatalog => 'Catalog';

  @override
  String get navOrders => 'My Orders';

  @override
  String get navAccount => 'Account';

  @override
  String get navLogin => 'Sign in';

  @override
  String get navLanguage => 'العربية';

  @override
  String get navLogout => 'Sign out';

  @override
  String get cartTooltip => 'Cart';

  @override
  String get cartTitle => 'My Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get cartSubtotal => 'Subtotal';

  @override
  String get cartDelivery => 'Delivery';

  @override
  String get cartVat => 'VAT';

  @override
  String get cartTotal => 'Total';

  @override
  String cartCheckout(String amount) {
    return 'Checkout ($amount)';
  }

  @override
  String get cartOrderPlaced => 'Your order has been placed';

  @override
  String get cartSignInRequired => 'Sign in first to complete your order';

  @override
  String get catalogEmpty => 'No products yet';

  @override
  String get catalogOther => 'Other products';

  @override
  String get productOutOfStock => 'Out of stock';

  @override
  String get ordersEmpty => 'No orders yet';

  @override
  String get ordersSignInPrompt => 'Sign in to see your orders';

  @override
  String orderNumber(String id) {
    return 'Order #$id';
  }

  @override
  String get retry => 'Retry';

  @override
  String get loginTitle => 'Sign in';

  @override
  String loginPreviewNotice(String phone, String password) {
    return 'Preview build: sign in with number $phone and password $password.';
  }

  @override
  String get loginPhoneLabel => 'Phone number';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get signUpTitle => 'Create account';

  @override
  String get signUpSuccess => 'Your account has been created';

  @override
  String get goToSignUp => 'No account? Create one';

  @override
  String get goToLogin => 'Have an account? Sign in';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get authInvalidPhone => 'Enter a valid mobile number like 05XXXXXXXX';

  @override
  String get authInvalidCredentials => 'Wrong phone number or password';

  @override
  String get authAlreadyRegistered =>
      'This number is already registered. Sign in with your password';

  @override
  String get authWeakPassword =>
      'Password is too short. Use at least 6 characters';

  @override
  String get authConfirmationRequired =>
      'Could not activate the account. Please contact support';

  @override
  String get authRateLimited =>
      'Too many attempts. Wait a moment and try again';

  @override
  String get authUnknownError =>
      'Could not connect. Check your internet and try again';

  @override
  String get loginSuccess => 'Signed in';

  @override
  String get accountTitle => 'Account';

  @override
  String accountSignedInAs(String phone) {
    return 'Signed in as $phone';
  }

  @override
  String get accountLoggedOut => 'Signed out';

  @override
  String get slogan => 'Materials, delivery and installation in one order';

  @override
  String get statusOpenCart => 'Open cart';

  @override
  String get statusAwaitingPayment => 'Awaiting payment';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusPreparing => 'Preparing';

  @override
  String get statusOutForDelivery => 'Out for delivery';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusRefunded => 'Refunded';
}
