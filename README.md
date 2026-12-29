# اطلب مسار — تطبيق العميل

تطبيق Flutter لطلب مواد البناء، التوصيل، والتركيب في طلب واحد، لمنصة
"اطلب مسار". يعتمد Supabase (Postgres + Auth + Realtime) كباك اند.

راجع [ARCHITECTURE.md](ARCHITECTURE.md) لشرح هيكلة الطبقات وكيف تضيف ميزة.

## التشغيل

```bash
flutter pub get
cp .env.example .env   # ثم عبّئ SUPABASE_URL وSUPABASE_ANON_KEY
flutter run -d chrome  # أو أي جهاز متصل
```

## الفحص قبل أي Commit

```bash
flutter analyze
flutter test
```

## الحالة الحالية

راجع [المراحل والمتبقي](STATUS.md) لمعرفة الجاهز والمتبقي وأين توقف العمل.

## جدول Supabase المطلوب لتشغيل الكتالوج والطلبات

انظر قسم "مخططات قاعدة البيانات" في دراسة الجدوى المنشورة. أهم ما يحتاجه
هذا التطبيق تحديداً للعمل فعلياً:

- `categories(id, name_ar, sort_order)`
- `products(id, category_id, kind, sku, name_ar, sale_price, unit, image_url, stock_qty)`
- `orders`, `order_items` بنفس الأعمدة المستخدمة في `Order.fromJson`
- دالة RPC باسم `place_order(p_address_id, p_items)` تُنشئ الطلب وبنوده
  معاً، وتُرجع صفّ الطلب الكامل مع `order_items` متداخلة.
- صلاحيات (RLS) تسمح لكل عميل بقراءة/إنشاء صفوفه فقط (`customer_id = auth.uid()`).
