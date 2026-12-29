import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/product.dart';

/// طبقة Service: الوحيدة التي "تعرف" أسماء جداول Supabase وأعمدتها.
/// لا تحتوي منطق عمل (ذلك في Repository)، فقط نداء خام يُرجع بيانات أو
/// يرمي استثناء Supabase، ويتولى Repository تحويله إلى [Result].
class ProductService {
  ProductService(this._client);

  final SupabaseClient _client;

  Future<List<Product>> fetchByCategory(String? categoryId) async {
    var query = _client.from('products').select();
    if (categoryId != null) {
      query = query.eq('category_id', categoryId);
    }
    final rows = await query.order('name_ar');
    return rows.map((row) => Product.fromJson(row)).toList();
  }

  Future<List<Product>> search(String term) async {
    final rows = await _client
        .from('products')
        .select()
        .ilike('name_ar', '%$term%')
        .limit(50);
    return rows.map((row) => Product.fromJson(row)).toList();
  }

  Future<Product> fetchById(String id) async {
    final row = await _client.from('products').select().eq('id', id).single();
    return Product.fromJson(row);
  }
}
