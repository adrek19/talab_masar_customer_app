import '../models/product.dart';

/// بيانات تجريبية للمعاينة فقط (ليست مخزَّنة ولا متصلة بأي خادم).
/// تُستخدم تلقائياً ما دام ملف .env غير مكوَّن بمشروع Supabase حقيقي،
/// حتى تُعاين تجربة المستخدم كاملة دون انتظار الربط الفعلي — تماماً
/// كحساب الاختبار الذي تطلبه آبل عند مراجعة التطبيق.
const demoPhone = '0500000000';
const demoPassword = '123456';

final demoProducts = <Product>[
  const Product(
    id: 'demo-cement',
    categoryId: 'cat-cement',
    kind: ProductKind.material,
    sku: 'CEM-50',
    nameAr: 'إسمنت مقاوم 50 كجم',
    salePrice: 19.5,
    unit: 'كيس',
    stockQty: 420,
  ),
  const Product(
    id: 'demo-rebar',
    categoryId: 'cat-steel',
    kind: ProductKind.material,
    sku: 'STL-12',
    nameAr: 'حديد تسليح 12 ملم',
    salePrice: 2850,
    unit: 'طن',
    stockQty: 18,
  ),
  const Product(
    id: 'demo-pipe',
    categoryId: 'cat-plumb',
    kind: ProductKind.material,
    sku: 'PVC-110',
    nameAr: 'ماسورة PVC صرف 110 ملم',
    salePrice: 34,
    unit: 'قطعة',
    stockQty: 260,
  ),
  const Product(
    id: 'demo-mixer',
    categoryId: 'cat-plumb',
    kind: ProductKind.material,
    sku: 'MIX-CHR',
    nameAr: 'خلاط مغسلة كروم',
    salePrice: 165,
    unit: 'قطعة',
    stockQty: 54,
  ),
  const Product(
    id: 'demo-tile',
    categoryId: 'cat-tile',
    kind: ProductKind.material,
    sku: 'TIL-6060',
    nameAr: 'بلاط بورسلان 60×60',
    salePrice: 42,
    unit: 'م²',
    stockQty: 980,
  ),
  const Product(
    id: 'demo-paint',
    categoryId: 'cat-paint',
    kind: ProductKind.material,
    sku: 'PNT-18',
    nameAr: 'دهان بلاستيك فاخر 18 لتر',
    salePrice: 210,
    unit: 'برميل',
    stockQty: 76,
  ),
  const Product(
    id: 'demo-cable',
    categoryId: 'cat-elec',
    kind: ProductKind.material,
    sku: 'CBL-25',
    nameAr: 'كيبل كهرباء 2.5 مم نحاس',
    salePrice: 310,
    unit: 'بكرة 100م',
    stockQty: 40,
  ),
  const Product(
    id: 'demo-install-mixer',
    categoryId: 'cat-service',
    kind: ProductKind.service,
    sku: 'SRV-MIX',
    nameAr: 'تركيب خلاط مغسلة',
    salePrice: 80,
    unit: 'خدمة',
    stockQty: 0,
  ),
  const Product(
    id: 'demo-install-tile',
    categoryId: 'cat-service',
    kind: ProductKind.service,
    sku: 'SRV-TIL',
    nameAr: 'تركيب بلاط (للمتر)',
    salePrice: 25,
    unit: 'م² خدمة',
    stockQty: 0,
  ),
];
