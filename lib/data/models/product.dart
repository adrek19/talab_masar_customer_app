/// نوع الصنف: مادة بناء فعلية، أو خدمة (مثل "تركيب مغسلة") تُباع كسطر
/// في نفس السلة. يطابق عمود kind في جدول products بقاعدة البيانات.
enum ProductKind {
  material,
  service;

  static ProductKind fromJson(String value) => switch (value) {
        'service' => ProductKind.service,
        _ => ProductKind.material,
      };

  String toJson() => name;
}

/// صنف مبيع: مادة بناء أو خدمة تركيب. غير قابل للتعديل بعد الإنشاء
/// (immutable)؛ أي تغيير ينتج نسخة جديدة عبر [copyWith].
class Product {
  const Product({
    required this.id,
    required this.categoryId,
    required this.kind,
    required this.sku,
    required this.nameAr,
    required this.salePrice,
    required this.unit,
    this.imageUrl,
    this.description,
    this.stockQty = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        categoryId: json['category_id'] as String,
        kind: ProductKind.fromJson(json['kind'] as String? ?? 'material'),
        sku: json['sku'] as String,
        nameAr: json['name_ar'] as String,
        salePrice: (json['sale_price'] as num).toDouble(),
        unit: json['unit'] as String? ?? 'قطعة',
        imageUrl: json['image_url'] as String?,
        description: json['description'] as String?,
        stockQty: json['stock_qty'] as num? ?? 0,
      );

  final String id;
  final String categoryId;
  final ProductKind kind;
  final String sku;
  final String nameAr;
  final double salePrice;
  final String unit;
  final String? imageUrl;
  final String? description;
  final num stockQty;

  bool get isService => kind == ProductKind.service;
  bool get isInStock => isService || stockQty > 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'category_id': categoryId,
        'kind': kind.toJson(),
        'sku': sku,
        'name_ar': nameAr,
        'sale_price': salePrice,
        'unit': unit,
        'image_url': imageUrl,
        'description': description,
        'stock_qty': stockQty,
      };

  Product copyWith({num? stockQty}) => Product(
        id: id,
        categoryId: categoryId,
        kind: kind,
        sku: sku,
        nameAr: nameAr,
        salePrice: salePrice,
        unit: unit,
        imageUrl: imageUrl,
        description: description,
        stockQty: stockQty ?? this.stockQty,
      );

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
