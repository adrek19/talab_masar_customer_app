import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/auth/auth_failure.dart';
import '../../../core/auth/phone_email.dart';
import '../../../core/config/env.dart';
import '../../../core/providers.dart';
import '../../../core/result/result.dart';
import '../../../data/repositories/demo_data.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_failure_l10n.dart';
import '../view_models/auth_view_model.dart';

const _minPasswordLength = 6;

/// دخول وإنشاء حساب برقم الجوال وكلمة المرور، دون رمز تحقق.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phoneController =
      TextEditingController(text: Env.isConfigured ? '' : demoPhone);
  final _passwordController = TextEditingController();
  bool _isSignUp = false;
  bool _obscurePassword = true;
  bool _busy = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _submit(AuthViewModel viewModel) async {
    final l10n = AppLocalizations.of(context)!;
    final isSignUp = _isSignUp;
    final phone = _phoneController.text;
    final password = _passwordController.text;

    if (normalizeSaudiPhone(phone) == null) {
      _showMessage(l10n.authInvalidPhone);
      return;
    }
    if (password.length < _minPasswordLength) {
      _showMessage(l10n.authWeakPassword);
      return;
    }

    setState(() => _busy = true);
    final command = isSignUp ? viewModel.signUp : viewModel.signIn;
    await command.execute((phone: phone, password: password));
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);

    switch (command.lastResult) {
      case Ok<void>():
        _showMessage(isSignUp ? l10n.signUpSuccess : l10n.loginSuccess);
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      case Error<void>(:final error):
        // الرقم مسجَّل مسبقاً: ننقل العميل إلى الدخول مباشرة.
        if (error case AuthFailure(kind: AuthFailureKind.alreadyRegistered)) {
          setState(() => _isSignUp = false);
        }
        _showMessage(authErrorMessage(error, l10n));
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = ref.watch(authViewModelProvider);
    final title = _isSignUp ? l10n.signUpTitle : l10n.loginTitle;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!Env.isConfigured)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFFEFF3F8),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: Text(l10n.loginPreviewNotice(demoPhone, demoPassword)),
              ),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.loginPhoneLabel,
                hintText: '05XXXXXXXX',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              onSubmitted: _busy ? null : (_) => _submit(viewModel),
              decoration: InputDecoration(
                labelText: l10n.loginPasswordLabel,
                suffixIcon: IconButton(
                  tooltip: _obscurePassword
                      ? l10n.passwordShow
                      : l10n.passwordHide,
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _busy ? null : () => _submit(viewModel),
              child: _busy
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(title),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed:
                  _busy ? null : () => setState(() => _isSignUp = !_isSignUp),
              child: Text(_isSignUp ? l10n.goToLogin : l10n.goToSignUp),
            ),
          ],
        ),
      ),
    );
  }
}
