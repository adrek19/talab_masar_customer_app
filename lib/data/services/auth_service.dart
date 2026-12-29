import 'package:supabase_flutter/supabase_flutter.dart';

/// يغلّف مصادقة Supabase بالإيميل وكلمة المرور. الإيميل هنا داخلي ومشتق
/// من رقم الجوال (راجع core/auth/phone_email.dart).
class AuthService {
  AuthService(this._client);

  final SupabaseClient _client;

  bool get isSignedIn => _client.auth.currentUser != null;
  String? get currentUserId => _client.auth.currentUser?.id;
  String? get currentUserEmail => _client.auth.currentUser?.email;
  Stream<AuthState> get onAuthStateChange => _client.auth.onAuthStateChange;

  Future<AuthResponse> signIn(String email, String password) =>
      _client.auth.signInWithPassword(email: email, password: password);

  Future<AuthResponse> signUp(
    String email,
    String password, {
    required String phone,
  }) =>
      _client.auth.signUp(
        email: email,
        password: password,
        data: {'phone': phone},
      );

  Future<void> signOut() => _client.auth.signOut();
}
