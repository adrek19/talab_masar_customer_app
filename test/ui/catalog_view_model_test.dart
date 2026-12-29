import 'package:flutter_test/flutter_test.dart';
import 'package:talab_masar/core/result/result.dart';
import 'package:talab_masar/data/models/category.dart';
import 'package:talab_masar/data/repositories/category_repository.dart';
import 'package:talab_masar/data/repositories/demo_data.dart';
import 'package:talab_masar/data/repositories/product_repository.dart';
import 'package:talab_masar/ui/catalog/view_models/catalog_view_model.dart';

class _StubCategories implements CategoryRepository {
  _StubCategories(this.result);

  final Result<List<ProductCategory>> result;

  @override
  Future<Result<List<ProductCategory>>> fetchAll() async => result;
}

Future<CatalogViewModel> _loaded(CategoryRepository categories) async {
  final viewModel = CatalogViewModel(FakeProductRepository(), categories);
  while (viewModel.load.lastResult == null) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  return viewModel;
}

int _count(CatalogViewModel vm) =>
    vm.sections.fold(0, (sum, s) => sum + s.products.length);

void main() {
  test('الأقسام مرتبة، وكل منتج يظهر مرة واحدة', () async {
    final viewModel = await _loaded(FakeCategoryRepository());
    expect(viewModel.sections.first.category?.nameAr, 'مواد بناء');
    expect(viewModel.sections.every((s) => s.category != null), isTrue);
    expect(_count(viewModel), demoProducts.length);
  });

  test('تعذّر تحميل الأقسام لا يخفي المنتجات', () async {
    final viewModel = await _loaded(
      _StubCategories(const Error(AppException('offline'))),
    );
    expect(viewModel.sections.single.category, isNull);
    expect(_count(viewModel), demoProducts.length);
  });
}
