import 'package:flutter_test/flutter_test.dart';
import 'package:talab_masar/core/auth/auth_failure.dart';
import 'package:talab_masar/core/auth/phone_email.dart';
import 'package:talab_masar/core/result/result.dart';
import 'package:talab_masar/data/repositories/auth_repository.dart';
import 'package:talab_masar/data/repositories/demo_data.dart';

void main() {
  test('كل صيغ الرقم الواحد تؤدي إلى الحساب نفسه', () {
    for (final input in [
      '0512345678',
      '512345678',
      '+966512345678',
      '00966 51 234 5678',
      '966512345678',
      '٠٥١٢٣٤٥٦٧٨',
    ]) {
      expect(normalizeSaudiPhone(input), '966512345678', reason: input);
    }
  });

  test('الأرقام غير الصالحة تُرفض', () {
    for (final input in ['', '05123', '0412345678', '05123456789', 'abc']) {
      expect(normalizeSaudiPhone(input), isNull, reason: input);
    }
  });

  test('الرقم يعود كما هو من الإيميل الداخلي', () {
    expect(emailToLocalPhone(phoneToEmail('966512345678')), '0512345678');
    expect(emailToLocalPhone('someone@gmail.com'), isNull);
    expect(emailToLocalPhone(null), isNull);
  });

  test('الحساب التجريبي يدخل بكلمة مروره فقط', () async {
    final repository = FakeAuthRepository();
    final wrong = await repository.signIn(demoPhone, 'wrong-password');
    expect(
      wrong,
      isA<Error<void>>().having(
        (e) => (e.error as AuthFailure).kind,
        'kind',
        AuthFailureKind.invalidCredentials,
      ),
    );
    expect(repository.isSignedIn, isFalse);

    expect((await repository.signIn(demoPhone, demoPassword)).isOk, isTrue);
    expect(repository.signedInPhone, demoPhone);
  });
}
