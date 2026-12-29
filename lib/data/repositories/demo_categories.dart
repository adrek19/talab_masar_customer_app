import '../models/category.dart';

/// تصنيفات تجريبية تطابق categoryId المستخدم في demo_data.dart، لعرض
/// المنتجات التجريبية مقسّمة إلى أقسام كما في قاعدة البيانات الفعلية.
const demoCategories = <ProductCategory>[
  ProductCategory(id: 'cat-cement', nameAr: 'مواد بناء', sortOrder: 1),
  ProductCategory(id: 'cat-elec', nameAr: 'كهرباء', sortOrder: 2),
  ProductCategory(id: 'cat-plumb', nameAr: 'سباكة', sortOrder: 3),
  ProductCategory(id: 'cat-steel', nameAr: 'حديد', sortOrder: 4),
  ProductCategory(id: 'cat-tile', nameAr: 'بلاط', sortOrder: 5),
  ProductCategory(id: 'cat-paint', nameAr: 'دهانات', sortOrder: 6),
  ProductCategory(id: 'cat-service', nameAr: 'خدمات تركيب', sortOrder: 7),
];
