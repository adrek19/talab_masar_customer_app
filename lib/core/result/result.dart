/// نوع موحّد لنتيجة أي عملية قد تفشل (شبكة، قاعدة بيانات، تحقق).
///
/// بدل رمي استثناء (throw) من طبقة Data، كل Service وRepository يعيد
/// [Result]&lt;T&gt;، فتُجبر كل ViewModel على معالجة حالتي النجاح والفشل
/// صراحة بدل try/catch متناثرة. هذا هو النمط الموصى به في دليل Flutter
/// الرسمي لهندسة التطبيقات.
///
/// مثال:
/// ```dart
/// final result = await productRepository.fetchProducts();
/// switch (result) {
///   case Ok<List<Product>>():
///     _products = result.value;
///   case Error<List<Product>>():
///     _errorMessage = result.error.toString();
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// بناء نتيجة ناجحة.
  factory Result.ok(T value) => Ok(value);

  /// بناء نتيجة فاشلة.
  factory Result.error(Exception error) => Error(error);
}

/// نتيجة ناجحة تحمل القيمة [value].
final class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// نتيجة فاشلة تحمل الخطأ [error].
final class Error<T> extends Result<T> {
  const Error(this.error);

  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}

/// امتداد صغير لتبسيط قراءة النتيجة في الواجهات دون switch كامل.
extension ResultExtension<T> on Result<T> {
  bool get isOk => this is Ok<T>;
  bool get isError => this is Error<T>;

  /// القيمة إن كانت النتيجة ناجحة، وإلا null.
  T? get valueOrNull => switch (this) {
        Ok<T>(value: final v) => v,
        Error<T>() => null,
      };

  /// رسالة الخطأ إن كانت النتيجة فاشلة، وإلا null.
  String? get errorMessageOrNull => switch (this) {
        Ok<T>() => null,
        Error<T>(error: final e) => e.toString(),
      };
}

/// استثناء عام لأخطاء طبقة Data (شبكة، Supabase، تحقق من المدخلات)
/// بدل تسريب أنواع استثناءات مكتبات خارجية إلى طبقة الواجهة.
class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}
