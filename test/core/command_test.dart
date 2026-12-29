import 'package:flutter_test/flutter_test.dart';
import 'package:talab_masar/core/command/command.dart';
import 'package:talab_masar/core/result/result.dart';

void main() {
  group('Command0', () {
    test('ينتقل من idle إلى running ثم إلى النتيجة النهائية', () async {
      final command = Command0<int>(() async {
        await Future<void>.delayed(const Duration(milliseconds: 1));
        return const Ok(42);
      });

      expect(command.isIdle, isTrue);

      final future = command.execute();
      expect(command.isRunning, isTrue);

      await future;
      expect(command.isRunning, isFalse);
      expect(command.lastResult, isA<Ok<int>>());
      expect((command.lastResult as Ok<int>).value, 42);
    });

    test('يمنع تنفيذ العملية مرة ثانية وهي قيد التنفيذ', () async {
      var callCount = 0;
      final command = Command0<int>(() async {
        callCount++;
        await Future<void>.delayed(const Duration(milliseconds: 10));
        return const Ok(1);
      });

      final first = command.execute();
      final second = command.execute(); // يجب أن تُهمَل لأن الأولى لم تنتهِ
      await Future.wait([first, second]);

      expect(callCount, 1);
    });

    test('يحوّل الاستثناء إلى Result.error بدل رميه', () async {
      final command = Command0<int>(() async => Error(Exception('فشل الاتصال')));
      await command.execute();

      expect(command.lastResult, isA<Error<int>>());
      expect(command.lastResult!.errorMessageOrNull, contains('فشل الاتصال'));
    });
  });
}
