/// أسباب فشل الدخول أو إنشاء الحساب التي تعرف الواجهة كيف تشرحها
/// للعميل بلغته.
enum AuthFailureKind {
  invalidPhone,
  invalidCredentials,
  alreadyRegistered,
  weakPassword,
  confirmationRequired,
  rateLimited,
  unknown,
}

class AuthFailure implements Exception {
  const AuthFailure(this.kind, {this.cause});

  final AuthFailureKind kind;
  final Object? cause;

  @override
  String toString() => 'AuthFailure(${kind.name}): $cause';
}
