import 'package:flutter/foundation.dart';

import '../result/result.dart';

/// حالة تنفيذ أمر (Command) واحد: خامل، قيد التنفيذ، أو انتهى بنتيجة.
///
/// الواجهة (View) تستمع لهذه الحالة لتقرر: تعطيل الزر، عرض مؤشر تحميل،
/// أو عرض رسالة الخطأ — دون أن تلمس منطق العملية نفسها.
sealed class CommandState<T> {
  const CommandState();
}

class CommandIdle<T> extends CommandState<T> {
  const CommandIdle();
}

class CommandRunning<T> extends CommandState<T> {
  const CommandRunning();
}

class CommandCompleted<T> extends CommandState<T> {
  const CommandCompleted(this.result);

  final Result<T> result;
}

/// يغلّف عملية غير متزامنة واحدة (نداء API، حفظ، دفع) بحيث:
/// - لا تُنفَّذ مرتين في آن واحد (يمنع ضغطتي زر متتاليتين على "ادفع").
/// - تُبلّغ المستمعين (عبر [ChangeNotifier]) بحالتها الحالية تلقائياً.
/// - تُرجع دائماً [Result] فتُغلق الباب أمام استثناء غير مُعالَج.
///
/// هذا هو نمط Command المستخدم في تطبيقات Flutter المرجعية (compass_app)
/// لربط الأزرار بعمليات طبقة البيانات دون تكرار الكود في كل ViewModel.
abstract class Command<T> extends ChangeNotifier {
  CommandState<T> _state = CommandIdle<T>();

  CommandState<T> get state => _state;

  bool get isRunning => _state is CommandRunning<T>;

  bool get isIdle => _state is CommandIdle<T>;

  /// النتيجة الأخيرة إن وُجدت، لعرضها لاحقاً دون إعادة التشغيل.
  Result<T>? get lastResult =>
      _state is CommandCompleted<T> ? (_state as CommandCompleted<T>).result : null;

  Future<void> _run(Future<Result<T>> Function() action) async {
    if (isRunning) {
      return; // يمنع التكرار أثناء التنفيذ
    }
    _state = CommandRunning<T>();
    notifyListeners();

    final result = await action();

    _state = CommandCompleted<T>(result);
    notifyListeners();
  }
}

/// أمر بلا مدخلات، مثل: تحميل قائمة المنتجات، أو تحميل طلبات العميل.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final Future<Result<T>> Function() _action;

  Future<void> execute() => _run(_action);
}

/// أمر بمدخل واحد، مثل: إضافة منتج للسلة، أو تأكيد الدفع بطريقة معيّنة.
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final Future<Result<T>> Function(A argument) _action;

  Future<void> execute(A argument) => _run(() => _action(argument));
}
