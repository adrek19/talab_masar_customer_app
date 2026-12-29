import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart' show AuthException;

import '../../core/auth/auth_failure.dart';
import '../../core/auth/phone_email.dart';
import '../../core/result/result.dart';
import '../services/auth_service.dart';
import 'demo_data.dart';

/// الدخول برقم الجوال وكلمة المرور، دون رمز تحقق. عند الفشل يكون الخطأ
/// دائماً [AuthFailure].
abstract class AuthRepository {
  bool get isSignedIn;
  String? get signedInPhone;
  Stream<bool> get signedInChanges;
  Future<Result<void>> signIn(String phone, String password);
  Future<Result<void>> signUp(String phone, String password);
  Future<void> signOut();
}

class AuthRepositorySupabase implements AuthRepository {
  AuthRepositorySupabase(this._service);

  final AuthService _service;

  @override
  bool get isSignedIn => _service.isSignedIn;

  @override
  String? get signedInPhone => emailToLocalPhone(_service.currentUserEmail);

  @override
  Stream<bool> get signedInChanges =>
      _service.onAuthStateChange.map((state) => state.session != null);

  @override
  Future<Result<void>> signIn(String phone, String password) =>
      _run(phone, (normalized) async {
        await _service.signIn(phoneToEmail(normalized), password);
      });

  @override
  Future<Result<void>> signUp(String phone, String password) =>
      _run(phone, (normalized) async {
        final response = await _service.signUp(
          phoneToEmail(normalized),
          password,
          phone: '+$normalized',
        );
        // لا جلسة بعد التسجيل = خيار «Confirm email» مفعَّل في Supabase.
        if (response.session == null) {
          throw const AuthFailure(AuthFailureKind.confirmationRequired);
        }
      });

  @override
  Future<void> signOut() => _service.signOut();

  Future<Result<void>> _run(
    String phone,
    Future<void> Function(String normalizedPhone) action,
  ) async {
    final normalized = normalizeSaudiPhone(phone);
    if (normalized == null) {
      return const Error(AuthFailure(AuthFailureKind.invalidPhone));
    }
    try {
      await action(normalized);
      return const Ok(null);
    } on AuthFailure catch (e) {
      return Error(e);
    } on AuthException catch (e) {
      return Error(AuthFailure(_kindOf(e.code), cause: e));
    } catch (e) {
      return Error(AuthFailure(AuthFailureKind.unknown, cause: e));
    }
  }

  AuthFailureKind _kindOf(String? code) => switch (code) {
        'invalid_credentials' => AuthFailureKind.invalidCredentials,
        'user_already_exists' ||
        'email_exists' =>
          AuthFailureKind.alreadyRegistered,
        'weak_password' => AuthFailureKind.weakPassword,
        'email_not_confirmed' => AuthFailureKind.confirmationRequired,
        'over_request_rate_limit' ||
        'over_email_send_rate_limit' =>
          AuthFailureKind.rateLimited,
        _ => AuthFailureKind.unknown,
      };
}

/// تنفيذ تجريبي بلا شبكة: يقبل فقط الحساب التجريبي [demoPhone] مع
/// [demoPassword]، تماماً كحساب الاختبار الذي تطلبه آبل عند مراجعة
/// التطبيق. أي بيانات أخرى تُرفض.
class FakeAuthRepository implements AuthRepository {
  final _controller = StreamController<bool>.broadcast();
  bool _isSignedIn = false;

  @override
  bool get isSignedIn => _isSignedIn;

  @override
  String? get signedInPhone => _isSignedIn ? demoPhone : null;

  @override
  Stream<bool> get signedInChanges => _controller.stream;

  @override
  Future<Result<void>> signIn(String phone, String password) async {
    final normalized = normalizeSaudiPhone(phone);
    if (normalized == null) {
      return const Error(AuthFailure(AuthFailureKind.invalidPhone));
    }
    if (normalized != normalizeSaudiPhone(demoPhone) ||
        password != demoPassword) {
      return const Error(AuthFailure(AuthFailureKind.invalidCredentials));
    }
    _isSignedIn = true;
    _controller.add(true);
    return const Ok(null);
  }

  /// الحساب التجريبي موجود مسبقاً، فلا إنشاء حسابات في المعاينة.
  @override
  Future<Result<void>> signUp(String phone, String password) async =>
      const Error(AuthFailure(AuthFailureKind.alreadyRegistered));

  @override
  Future<void> signOut() async {
    _isSignedIn = false;
    _controller.add(false);
  }
}
