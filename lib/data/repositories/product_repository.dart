import '../../core/result/result.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import 'demo_data.dart';

/// واجهة مجردة (abstract) تصف ما تحتاجه الواجهات من بيانات المنتجات،
/// بمعزل عن مصدرها الفعلي (Supabase اليوم، أو أي مصدر آخر لاحقاً).
/// ViewModel يعتمد على هذه الواجهة لا على التنفيذ، فيسهل اختباره بمزيّف
/// (fake/mock) دون اتصال شبكة فعلي.
abstract class ProductRepository {
  Future<Result<List<Product>>> fetchByCategory(String? categoryId);
  Future<Result<List<Product>>> search(String term);
  Future<Result<Product>> fetchById(String id);
}

/// التنفيذ الفعلي عبر Supabase: يستدعي [ProductService] الخام، ويحوّل أي
/// استثناء إلى [Error] بدل تسريبه للواجهة.
class ProductRepositorySupabase implements ProductRepository {
  ProductRepositorySupabase(this._service);

  final ProductService _service;

  @override
  Future<Result<List<Product>>> fetchByCategory(String? categoryId) async {
    try {
      final products = await _service.fetchByCategory(categoryId);
      return Ok(products);
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  @override
  Future<Result<List<Product>>> search(String term) async {
    try {
      return Ok(await _service.search(term));
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  @override
  Future<Result<Product>> fetchById(String id) async {
    try {
      return Ok(await _service.fetchById(id));
    } catch (e) {
      return Error(_wrap(e));
    }
  }

  Exception _wrap(Object e) =>
      e is Exception ? e : Exception('تعذّر تحميل المنتجات: $e');
}

/// تنفيذ تجريبي بلا شبكة، يعيد [demoProducts] مباشرة. يُستخدم تلقائياً
/// قبل ربط مشروع Supabase حقيقي (راجع providers.dart).
class FakeProductRepository implements ProductRepository {
  @override
  Future<Result<List<Product>>> fetchByCategory(String? categoryId) async {
    final products = categoryId == null
        ? demoProducts
        : demoProducts.where((p) => p.categoryId == categoryId).toList();
    return Ok(products);
  }

  @override
  Future<Result<List<Product>>> search(String term) async {
    final q = term.trim();
    if (q.isEmpty) {
      return Ok(demoProducts);
    }
    return Ok(demoProducts.where((p) => p.nameAr.contains(q)).toList());
  }

  @override
  Future<Result<Product>> fetchById(String id) async {
    final match = demoProducts.where((p) => p.id == id);
    if (match.isEmpty) {
      return Error(Exception('الصنف غير موجود'));
    }
    return Ok(match.first);
  }
}
