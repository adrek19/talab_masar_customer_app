import '../../core/result/result.dart';
import '../models/category.dart';
import '../services/category_service.dart';
import 'demo_categories.dart';

/// واجهة مجردة لمصدر التصنيفات، بمعزل عن كونه Supabase أو بيانات تجريبية.
abstract class CategoryRepository {
  Future<Result<List<ProductCategory>>> fetchAll();
}

class CategoryRepositorySupabase implements CategoryRepository {
  CategoryRepositorySupabase(this._service);

  final CategoryService _service;

  @override
  Future<Result<List<ProductCategory>>> fetchAll() async {
    try {
      return Ok(await _service.fetchAll());
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  Exception _wrap(Object e) =>
      e is Exception ? e : AppException('تعذّر تحميل الأقسام: $e');
}

/// تنفيذ تجريبي بلا شبكة، يطابق categoryId المستخدم في demo_data.dart.
class FakeCategoryRepository implements CategoryRepository {
  @override
  Future<Result<List<ProductCategory>>> fetchAll() async =>
      const Ok(demoCategories);
}
