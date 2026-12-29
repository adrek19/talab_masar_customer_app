/// تصنيف المنتجات (مواد بناء، كهرباء، سباكة...)، يُستخدم لتقسيم شاشة
/// الكتالوج إلى أقسام بدل عرض كل المنتجات في شبكة واحدة.
class ProductCategory {
  const ProductCategory({
    required this.id,
    required this.nameAr,
    required this.sortOrder,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
        id: json['id'] as String,
        nameAr: json['name_ar'] as String,
        sortOrder: json['sort_order'] as int? ?? 0,
      );

  final String id;
  final String nameAr;
  final int sortOrder;

  @override
  bool operator ==(Object other) => other is ProductCategory && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
