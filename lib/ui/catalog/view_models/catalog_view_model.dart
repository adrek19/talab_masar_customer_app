import 'package:flutter/foundation.dart';

import '../../../core/command/command.dart';
import '../../../core/result/result.dart';
import '../../../data/models/category.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/category_repository.dart';
import '../../../data/repositories/product_repository.dart';

/// قسم واحد في شاشة الكتالوج: تصنيف مع منتجاته. [category] تكون null
/// للمنتجات التي لا يُعرف تصنيفها، فتظهر في قسم أخير بدل أن تختفي.
class CatalogSection {
  const CatalogSection({required this.category, required this.products});

  final ProductCategory? category;
  final List<Product> products;
}

/// ViewModel شاشة الكتالوج: لا يستورد أي شيء من Flutter UI (لا Widget
/// ولا BuildContext)، فيمكن اختباره بوحدات (unit tests) بلا تشغيل واجهة.
/// الشاشة (View) تقرأ منه فقط ولا تحتوي منطقاً سوى العرض.
class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._productRepository, this._categoryRepository) {
    load = Command0<List<Product>>(_load)..execute();
  }

  final ProductRepository _productRepository;
  final CategoryRepository _categoryRepository;

  late final Command0<List<Product>> load;

  List<CatalogSection> _sections = const [];
  List<CatalogSection> get sections => _sections;

  String get errorMessage =>
      load.lastResult?.errorMessageOrNull ?? 'حدث خطأ غير متوقع';

  /// تعذّر تحميل الأقسام وحدها لا يمنع عرض المنتجات.
  Future<Result<List<Product>>> _load() async {
    final (categoriesResult, productsResult) = await (
      _categoryRepository.fetchAll(),
      _productRepository.fetchByCategory(null),
    ).wait;
    if (productsResult case Ok<List<Product>>(value: final products)) {
      _sections = _groupByCategory(
        categoriesResult.valueOrNull ?? const [],
        products,
      );
      notifyListeners();
    }
    return productsResult;
  }

  static List<CatalogSection> _groupByCategory(
    List<ProductCategory> categories,
    List<Product> products,
  ) {
    final sorted = [...categories]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final remaining = [...products];
    final sections = <CatalogSection>[];
    for (final category in sorted) {
      final own =
          remaining.where((p) => p.categoryId == category.id).toList();
      if (own.isNotEmpty) {
        sections.add(CatalogSection(category: category, products: own));
        remaining.removeWhere((p) => p.categoryId == category.id);
      }
    }
    if (remaining.isNotEmpty) {
      sections.add(CatalogSection(category: null, products: remaining));
    }
    return sections;
  }
}
