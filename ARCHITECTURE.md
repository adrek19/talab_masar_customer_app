# هيكلة الكود

هذا المشروع يتبع [دليل Flutter الرسمي لهندسة التطبيقات](https://docs.flutter.dev/app-architecture)،
بثلاث طبقات واضحة الاتجاه (لا تعتمد طبقة على التي فوقها):

```
UI  →  Data
(Views + ViewModels)  →  (Repositories + Services)
```

## 1. طبقة Data (`lib/data/`)

- **`models/`** — كلاسات Dart عادية (OOP) غير قابلة للتعديل (immutable):
  `Product`, `Cart`/`CartItem`, `Order`/`OrderItem`, `Address`. كل كلاس له
  `fromJson`/`toJson` يدويين (بلا codegen)، و`copyWith` عند الحاجة.
  منطق الحساب (مثل حد التوصيل المجاني والضريبة في `Cart`) يعيش هنا، لا في
  الواجهة، فيبقى في مكان واحد قابل للاختبار (انظر `test/data/models/`).

- **`services/`** — الوحيدة التي "تعرف" Supabase: أسماء الجداول والأعمدة
  واستدعاءات RPC. لا منطق عمل هنا، فقط نداء خام قد يرمي استثناء.

- **`repositories/`** — واجهة مجردة (`abstract class`) + تنفيذ (`...Supabase`).
  كل دالة تُرجع `Result<T>` بدل رمي استثناء أو إرجاع null. الـ ViewModel
  يعتمد على الواجهة المجردة فقط، فيمكن استبدال التنفيذ باختبار مزيّف
  (fake) دون لمس بقية الكود.

## 2. طبقة UI (`lib/ui/<feature>/`)

كل ميزة (catalog، cart، orders، auth...) فيها:

- **`view_models/`** — كلاس يرث `ChangeNotifier`، يحمل حالة الشاشة
  (`products`, `cart`...) وأوامر (`Command`) للعمليات غير المتزامنة.
  لا يستورد أي شيء من `material_ui` أو `BuildContext` — يُختبر بوحدات
  (unit tests) بسرعة، كما في `test/core/command_test.dart`.

- **`widgets/`** — الشاشة نفسها (`StatelessWidget`/`ConsumerWidget`).
  تقرأ من الـ ViewModel وتعرضه فقط؛ لا تحسب شيئاً بنفسها.

## 3. أنماط `core/` المشتركة

- **`core/result/result.dart`** — `sealed class Result<T>` بفرعين
  `Ok<T>`/`Error<T>`. يُجبر كل من يستهلك طبقة Data على معالجة النجاح
  والفشل صراحة (`switch` أو `if (result case Ok<T>())`).

- **`core/command/command.dart`** — `Command0`/`Command1` تغلّف عملية
  غير متزامنة واحدة، وتمنع تكرار تنفيذها أثناء التحميل، وتُبلّغ الواجهة
  بحالتها (idle / running / completed) عبر `ChangeNotifier`. هذا ما يربط
  زر "حمّل" أو "ادفع" بعملية في Repository دون تكرار try/catch ومؤشرات
  تحميل يدوية في كل شاشة.

- **`core/providers.dart`** — حقن الاعتماديات (DI) بـ Riverpod: كل
  Provider يبني الطبقة التي فوقه من التي تحتها
  (`SupabaseClient → Service → Repository → ViewModel`).
  هذا هو المكان الوحيد الذي "يُركّب" فيه التطبيق.

- **`core/router/app_router.dart`** — مسارات `go_router`، بما يسمح
  بفتح رابط تتبّع طلب مباشرة (`/orders/<id>`) من إشعار أو واتساب.

## لماذا Riverpod لا Provider العادي؟

دليل Flutter الرسمي لا يفرض مكتبة حالة بعينها، ويذكر Riverpod صراحة كخيار
متوافق مع هذه الهندسة. اخترناه هنا لأنه:

- يحقن الاعتماديات ويدير الحالة بأداة واحدة (`ref.watch`) بدل اثنتين.
- `autoDispose` يحرّر ذاكرة شاشة الكتالوج أو الطلبات عند مغادرتها.
- يدعم اختبار كل Provider بمعزل عن الواجهة (`ProviderContainer`).

## إضافة ميزة جديدة: قائمة خطوات ثابتة

1. أضف النموذج في `data/models/` (إن لم يوجد).
2. أضف `Service` خام في `data/services/` يستدعي Supabase مباشرة.
3. أضف `Repository` (واجهة + تنفيذ) في `data/repositories/` يُرجع `Result`.
4. سجّل Provider للـ Service والـ Repository في `core/providers.dart`.
5. أنشئ مجلد `ui/<feature>/` بفرعين `view_models/` و`widgets/`.
6. اكتب اختبار وحدة لمنطق الـ ViewModel أو النموذج أولاً إن أمكن، قبل
   الشاشة نفسها (راجع `test/`).
7. أضف المسار في `core/router/app_router.dart`.

## قاعدة بيانات Supabase

الجداول (28 جدولاً) ومخططات الحالة والنشاط موثقة في دراسة الجدوى:
اطلب رابط صفحة "اطلب مسار" من مالك المشروع، أو راجع `supabase/` حين
تُضاف ملفات الهجرة (migrations) الفعلية.
