import 'package:flutter/foundation.dart';

import '../../../core/command/command.dart';
import '../../../data/repositories/auth_repository.dart';

typedef Credentials = ({String phone, String password});

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._authRepository) {
    signIn = Command1<void, Credentials>(
      (c) => _authRepository.signIn(c.phone, c.password),
    );
    signUp = Command1<void, Credentials>(
      (c) => _authRepository.signUp(c.phone, c.password),
    );
  }

  final AuthRepository _authRepository;

  late final Command1<void, Credentials> signIn;
  late final Command1<void, Credentials> signUp;
}
