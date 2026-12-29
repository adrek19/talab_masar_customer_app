import '../../core/auth/auth_failure.dart';
import '../../l10n/app_localizations.dart';

String authErrorMessage(Exception error, AppLocalizations l10n) =>
    switch (error is AuthFailure ? error.kind : AuthFailureKind.unknown) {
      AuthFailureKind.invalidPhone => l10n.authInvalidPhone,
      AuthFailureKind.invalidCredentials => l10n.authInvalidCredentials,
      AuthFailureKind.alreadyRegistered => l10n.authAlreadyRegistered,
      AuthFailureKind.weakPassword => l10n.authWeakPassword,
      AuthFailureKind.confirmationRequired => l10n.authConfirmationRequired,
      AuthFailureKind.rateLimited => l10n.authRateLimited,
      AuthFailureKind.unknown => l10n.authUnknownError,
    };
